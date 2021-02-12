From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.4.2 -> 1.4.4
Date: Fri, 12 Feb 2021 01:35:55 +0000
Message-ID: <112833.rc574942597@nixpkgs.nixlore.dev>
In-Reply-To: <112833.rc574912183@nixpkgs.nixlore.dev>
References: <112833@nixpkgs.nixlore.dev> <112833.rc574912183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112833#discussion_r574942597
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -2,21 +2,21 @@
>  
>  buildGoModule rec {
>    pname = "tailscale";
> -  version = "1.4.2";
> -  tagHash = "f40ccb086c4c3f09b3cc67b7c559bd2c5d3cf953"; # from `git rev-parse v1.4.2`
> +  version = "1.4.4";
> +  tagHash = "f40ccb086c4c3f09b3cc67b7c559bd2c5d3cf953"; # from `git rev-parse v1.4.4`

keeping the commit hash makes it a bit hard automatizing the updates, what do you think of using `src.rev`?
```diff
--- i/pkgs/servers/tailscale/default.nix
+++ w/pkgs/servers/tailscale/default.nix
@@ -25,7 +24,7 @@ buildGoModule rec {
   preBuild = ''
     export buildFlagsArray=(
       -tags="xversion"
-      -ldflags="-X tailscale.com/version.Long=${version} -X tailscale.com/version.Short=${version} -X tailscale.com/version.GitCommit=${tagHash}"
+      -ldflags="-X tailscale.com/version.Long=${version} -X tailscale.com/version.Short=${version} -X tailscale.com/version.GitCommit=${src.rev}"
     )
   '';
```
```
$ result/bin/tailscale version
1.4.4
  tailscale commit: v1.4.4
  go version: go1.15.7
```
