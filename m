From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:14:15 +0000
Message-ID: <247256.rc1288463943@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287545854@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287545854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288463943
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -180,6 +196,8 @@ in
>      users.groups.xrdp = {};
>  
>      security.pam.services.xrdp-sesman = { allowNullPassword = true; startSession = true; };
> +
> +    warnings = lib.optional (!config.hardware.pulseaudio.enable) "xrdp: pulseaudio is not enabled, sessions will have no audio";

This warning is still a bad idea, generally warnings are used to inform the user about broken configs but having `pulseaudio` module disabled is not broken.

This warning could make sense if the user has `pulseaudio` disabled and this had some flag like `services.networking.xrdp.enableAudio`.

Actually having this option looks like a good idea anyway, so I think we should include this flag.
