From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Tue, 21 Mar 2023 09:48:56 +0000
Message-ID: <222139.rc1143117420@nixpkgs.nixlore.dev>
In-Reply-To: <222139.patch.72f784dbbe55@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev> <222139.patch.72f784dbbe55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#discussion_r1143117420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -21,27 +21,76 @@ let
> [...]
> +  };
> +
> +  # https://github.com/NixOS/nixpkgs/pull/48193/files#diff-b65952dbe5271c002fbc941b01c3586bf5050ad0e6aa6b2fcc74357680e103ea
> +  preFixup =
> +    if stdenv.isLinux then
> +      let
> +        libPath = lib.makeLibraryPath [ stdenv.cc.cc ];
> +      in

```suggestion
  preFixup =
    let
        libPath = lib.makeLibraryPath [ stdenv.cc.cc ];
      in lib.optionalString stdenv.isLinux
```
