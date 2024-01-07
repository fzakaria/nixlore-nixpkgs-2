From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 22:53:32 +0000
Message-ID: <247256.rc1444087610@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444085379@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444085379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444087610
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -44,7 +48,12 @@ in
>  
>        enable = mkEnableOption (lib.mdDoc "xrdp, the Remote Desktop Protocol server");
>  
> -      package = mkPackageOption pkgs "xrdp" { };
> +      package = mkPackageOptionMD pkgs "xrdp" { };
> +
> +      audio = {
> +        enable = mkEnableOption (lib.mdDoc "enable audio support for xrdp sessions. So far it only works with pulseaudio sessions on the server side. No pipewire.");

I did as the code suggestion
