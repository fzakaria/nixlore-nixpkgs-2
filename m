From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 22:43:28 +0000
Message-ID: <234615.rc1291839434@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227436606@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227436606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291839434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                    options = {
> +                      keyfiles = lib.mkOption {
> +                        type = with lib.types; listOf (oneOf [ path package ]);
> +                        default = [ ];
> +                        description = lib.mdDoc "A list of dconf keyfiles.";
> +                      };
> +                      settings = lib.mkOption {
> +                        type = lib.types.attrs;

> The slash format is native to dconf keyfiles but the nested format is native to nix.

Yes, NixOS modules use nested attribute sets for their options but dconf is not NixOS. When modelling a domain, we should stick as closely as possible to it.

> With nested format, it's easier to take advantage of nix features without dealing with key strings. The lockSubpaths is an example.

I think we should leave `lockSubpaths` for a future PR. I do not like modules mixing custom NixOS-specific options with upstream ones and it could be easily replicated with something like:

```nix
rec {
  settings = {
    "foo/bar/baz" = {
      k1 = true;
    };
    "foo/bar/qux".k2 = true;
    "foo/miz/ter".k3 = "str";
  };
  locks =
    let
      lockedSubpaths = [
        "foo/bar"
      ];
      shouldBeLocked = path: lib.any (lockedSubpath: lib.hasPrefix "${lockedSubpath}/"  "${path}/") lockedSubpaths;
    in
    lib.concatMapAttrs (dirPath: keys: lib.concatMapAttrs (key: val: let path = "${dirPath}/${key}"; in { ${path} = shouldBeLocked path; }) keys) settings;
}
```

(In most cases, `shouldBeLocked` will just be `lib.const true` anyway.)
