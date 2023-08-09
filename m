From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:04:58 +0000
Message-ID: <247256.rc1288451557@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287545854@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287545854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288451557
X-GitHub-Login: lucasew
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

Do pipewire-pulse support pulseaudio modules?

One thing is client compatibility, another one is plugin compatibility.
