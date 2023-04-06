From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Thu, 06 Apr 2023 08:00:58 +0000
Message-ID: <219825.rc1159424306@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1153318684@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1153318684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1159424306
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39266,7 +39266,7 @@ with pkgs;
>    dapper = callPackage ../development/tools/dapper { };
>  
>    kube3d =  callPackage ../applications/networking/cluster/kube3d {
> -    buildGoModule = buildGo118Module; # tests fail with 1.19
> +    buildGoModule = buildGo120Module;

It wasn't at the time, thanks for raising

```
λ git branch | grep '*'
* kube3d-update
λ rg "^  buildGoModule ="
pkgs/top-level/all-packages.nix
24242:  buildGoModule = buildGo119Module;
λ git checkout master
Switched to branch 'master'
Your branch is up to date with 'origin/master'.
λ rg "^  buildGoModule ="
pkgs/top-level/all-packages.nix
24381:  buildGoModule = buildGo120Module;
```
