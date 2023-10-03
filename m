From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 03 Oct 2023 08:08:09 +0000
Message-ID: <254405.rc1343679452@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1343645871@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1343645871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343679452
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,152 @@ in
> [...]
> +      (mkIf cfg.flake.setNixPath {
> +        environment.etc."nix/inputs/nixpkgs".source = mkDefault cfg.flake.source;
> +        nix.nixPath = mkDefault [ "nixpkgs=/etc/nix/inputs/nixpkgs" ];
> +      })
> +      (mkIf cfg.flake.setFlakeRegistry {
> +        nix.registry.nixpkgs.to = mkDefault {
> +          type = "path";
> +          path = cfg.flake.source;

I don't believe that this should ever apply: with local paths and flakes you get this:

```
configs/nix » ls -la /nix/store/9qb2r3dqpyn25hyxzm9fys98jpgjrwk0-source
total 43185
dr-xr-xr-x     8 root root       19 Dec 31  1969 .
drwxrwxr-t 26439 root nixbld 109327 Oct  3 01:05 ..
dr-xr-xr-x    13 root root       29 Dec 31  1969 doc
dr-xr-xr-x     4 root root       11 Dec 31  1969 .github
dr-xr-xr-x     6 root root       37 Dec 31  1969 lib
dr-xr-xr-x     3 root root        6 Dec 31  1969 maintainers
dr-xr-xr-x     7 root root       13 Dec 31  1969 nixos
dr-xr-xr-x    19 root root       20 Dec 31  1969 pkgs
-r--r--r--     1 root root    36259 Dec 31  1969 CONTRIBUTING.md
-r--r--r--     1 root root     1097 Dec 31  1969 COPYING
-r--r--r--     1 root root      971 Dec 31  1969 default.nix
-r--r--r--     1 root root     2661 Dec 31  1969 .editorconfig
-r--r--r--     1 root root     2733 Dec 31  1969 flake.nix
-r--r--r--     1 root root      662 Dec 31  1969 .gitattributes
-r--r--r--     1 root root     3133 Dec 31  1969 .git-blame-ignore-revs
-r--r--r--     1 root root      519 Dec 31  1969 .gitignore
-r--r--r--     1 root root      846 Dec 31  1969 .mailmap
-r--r--r--     1 root root     5186 Dec 31  1969 README.md
-r--r--r--     1 root root        6 Dec 31  1969 .version
```

And with non-flakes, you would have to make the path into a string with context, which you would want to fetchGit anyway to make the name correct, among other things.
