From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: don't leak the kernel reference into nvidia-settings
Date: Sat, 04 Feb 2023 02:56:58 +0000
Message-ID: <214364.rc1096470356@nixpkgs.nixlore.dev>
In-Reply-To: <214364.patch.858e9e36fb30@nixpkgs.nixlore.dev>
References: <214364@nixpkgs.nixlore.dev> <214364.patch.858e9e36fb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214364#discussion_r1096470356
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -25,7 +25,7 @@ let
>        cd src/libXNVCtrl
>      '';
>  
> -    makeFlags = nvidia_x11.makeFlags ++ [
> +    makeFlags = nvidia_x11.kernel.makeFlags ++ [

Are these kernel.makeFlags even required, I thought they are only useful for kernel modules.
