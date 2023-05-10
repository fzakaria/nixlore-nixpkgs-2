From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 18:06:25 +0000
Message-ID: <230832.rc1190245535@nixpkgs.nixlore.dev>
In-Reply-To: <230832.patch.af171a550170@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.patch.af171a550170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1190245535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,75 @@
>  { lib, stdenv, writeScript, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
> -
>  buildFHSEnv rec {
>    name = "houdini-${unwrapped.version}";
>  
> +  dieWithParent = false;  # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
> +
> +  unsharePid = false;  # houdini needs to communicate with hserver process that it seem to be checking to be present in running processes

```suggestion
  # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
  dieWithParent = false;

  # houdini needs to communicate with hserver process that it seem to be checking to be present in running processes
  unsharePid = false;
```
