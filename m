From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 08 Aug 2023 19:14:09 +0000
Message-ID: <247256.rc1287545854@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1287545854
X-GitHub-Login: chvp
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

I am personally not interested in sound via xrdp and don't have pulseaudio enabled on my system (I use pipewire). This warning therefore seems too eager to me.
