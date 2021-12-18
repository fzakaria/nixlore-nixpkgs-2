From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 18:22:01 +0000
Message-ID: <149532.rc771851698@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844191@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771851698
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -36,6 +60,43 @@ let
> [...]
> +              (t == "directory" -> baseNameOf n != "tests")
> +              && (t == "file" -> hasSuffix ".nix" n)
> +            );
> +      in
> +        pkgs.runCommand "lazy-options.json" {
> +          libPath = filter "${toString pkgs.path}/lib";
> +          pkgsLibPath = filter "${toString pkgs.path}/pkgs/pkgs-lib";
> +          nixosPath = filter "${toString pkgs.path}/nixos";

My understanding of this code was wrong at first.
I think we can optimize the case of an already in-store `pkgs.path`, such as with flakes, niv or really any nix-based pinning method. In this case, we don't have to copy anything, as the path is already in the store, ready to be used in a build. e.g.

```nix
if lib.isStorePath pkgs.path
  then "${builtins.storePath pkgs.path}/lib"
  else filter "${toString pkgs.path}/lib"
```

`builtins.storePath` is supported under both pure and restricted evaluation. It basically adds the store path to the context rather than adding a _new_ directory to the store.
