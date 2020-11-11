From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: support alsa
Date: Wed, 11 Nov 2020 22:53:06 +0000
Message-ID: <103485.rc521686313@nixpkgs.nixlore.dev>
In-Reply-To: <103485.patch.d3521527b4ad@nixpkgs.nixlore.dev>
References: <103485@nixpkgs.nixlore.dev> <103485.patch.d3521527b4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103485#discussion_r521686313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -45,7 +45,7 @@ in mkDerivation {
>      qtscript qtwebchannel qtwebengine qtimageformats qtsvg qttools qtwayland
>    ];
>  
> -  runtimeDependencies = optional pulseaudioSupport libpulseaudio;
> +  runtimeDependencies = [ alsaLib ] ++ optional pulseaudioSupport libpulseaudio;

shouldn't this be a linux only option?
