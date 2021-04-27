From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movine: init at 0.11.0
Date: Tue, 27 Apr 2021 10:19:34 +0000
Message-ID: <120754.rc621072950@nixpkgs.nixlore.dev>
In-Reply-To: <120754.rc620943978@nixpkgs.nixlore.dev>
References: <120754@nixpkgs.nixlore.dev> <120754.rc620943978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120754#discussion_r621072950
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16499,6 +16499,8 @@ in
>  
>    mono-addins = callPackage ../development/libraries/mono-addins { };
>  
> +  movine = callPackage ../development/tools/database/movine { };

I was not able to build this with unstable nix any more, so I discarded those changes.
Is this strictly necessary? I will have to look into why it fails on unstable, in that case.
Edit: Referring to the darwin inherit, specifically.
`{ rustPlatform, fetchFromGitHub, lib, stdenv, pkg-config, postgresql, sqlite, openssl, Security }:`
```
$ nix-build -E '(import <nixpkgs> {}).callPackage ./default.nix {}'
error: anonymous function at /home/crns/code/repos/NixOS/nixpkgs/pkgs/development/tools/database/movine/default.nix:1:1 called without required argument 'Security'

       at /nix/store/5n41361gyp2pbr10hmgmn9khkswcqvlb-nixpkgs-21.05pre284216.8d0340aee5c/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```
