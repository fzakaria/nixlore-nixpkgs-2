From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Wed, 13 Apr 2022 20:05:50 +0000
Message-ID: <163170.rc849851439@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r849851439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -51,10 +77,10 @@ mkDerivation rec{
>    ];
>  
>    meta = with lib;{
> -    description = "An audio effect processor for PipeWire clients";
> +    description = "An audio effect processor for " + (if usePipewire then "PipeWire" else "Pulseaudio") + " clients";

Please don't make this conditional.
