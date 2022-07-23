From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 10:38:26 +0000
Message-ID: <182218.rc928108182@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928108182
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pentablet-drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/os-specific/linux/pentablet-drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +let
> +  dataDir = "var/lib/xppend1v2";
> +in
> +stdenv.mkDerivation {
> +  pname = "xp-pen-deco-01-v2-driver";
> +  version = "3.2.3.220323-1";
> +  src = fetchzip {
> +    url = "https://www.xp-pen.com/download/file/id/1936/pid/440/ext/gz.html#.tar.gz";

You could add `name` here as well, so that logs show you're downloading that instead of `gz.html#.tar.gz`. 
```suggestion
    name = "xp-pen-deco-01-v2-driver-${version}.tar.gz";
    url = "https://www.xp-pen.com/download/file/id/1936/pid/440/ext/gz.html#.tar.gz":
```
