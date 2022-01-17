From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 17 Jan 2022 19:42:41 +0000
Message-ID: <154348.rc786258764@nixpkgs.nixlore.dev>
In-Reply-To: <154348.patch.6cbf83ba01e4@nixpkgs.nixlore.dev>
References: <154348@nixpkgs.nixlore.dev> <154348.patch.6cbf83ba01e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154348#discussion_r786258764
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysvinit/default.nix b/pkgs/os-specific/linux/sysvinit/default.nix
> @@ -1,9 +1,8 @@
>  { lib, stdenv, fetchurl, withoutInitTools ? false }:
>  
> -let version = "3.01"; in
> -
> -stdenv.mkDerivation {
> -  name = (if withoutInitTools then "sysvtools" else "sysvinit") + "-" + version;
> +stdenv.mkDerivation rec {
> +  pname = (if withoutInitTools then "sysvtools" else "sysvinit");

```suggestion
  pname = if withoutInitTools then "sysvtools" else "sysvinit";
```
