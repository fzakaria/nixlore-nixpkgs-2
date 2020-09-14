From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdvlk: 2020.Q3.4 -> 2020.Q3.5 and add 32-bit build
Date: Mon, 14 Sep 2020 15:12:58 +0000
Message-ID: <97976.rc488011338@nixpkgs.nixlore.dev>
In-Reply-To: <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
References: <97976@nixpkgs.nixlore.dev> <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97976#discussion_r488011338
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -182,7 +182,11 @@ GPU1:
> [...]
>  	be forced as follows:
> 
> -	<programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
> +	<programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = with pkgs; [
> +  <package>amdvlk</package>
> +];
> +
> +<xref linkend="opt-hardware.opengl.extraPackages32"/> = with pkgs.driversi686Linux; [

Here it would also be better to use
```
  pkgs.driversi686Linux<package>amdvlk</package>
```
