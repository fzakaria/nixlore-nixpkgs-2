From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Tue, 30 Nov 2021 11:13:37 +0000
Message-ID: <147845.rc759175503@nixpkgs.nixlore.dev>
In-Reply-To: <147845.rc759082541@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev> <147845.rc759082541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#discussion_r759175503
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -96,10 +127,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> +
>    meta = with lib; {
> -    homepage = "https://www.getpostman.com";
> +    homepage = "https://www.postman.com/";
>      description = "API Development Environment";
> -    license = licenses.postman;
> +    #license = licenses.postman;

Sorry, I had commented it to test the build. Uncommenting it and running `nix build .#postman` from the `nixpkgs` root yields the below, but none of those are feasible solutions:
a) environment variable isn't used with `nix build .#postman` (flake builds don't use this? I might need `impure`?)
b) I have already done this in my system flake, but it's not used, because I'm building from this repo's flake which doesn't have that option enabled
c) irrelevant, because these aren't flake commands

If you have any suggestion on improving my workflow beyond commenting out the license then I'd appreciate it!

```bash
$ nix build .#postman
error: Package ‘postman-9.2.0’ in /nix/store/npq55pcd6p5m90k2360q8mvgl93cipzx-source/pkgs/development/web/postman/default.nix:136 has an unfree license (‘postman’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "postman"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
