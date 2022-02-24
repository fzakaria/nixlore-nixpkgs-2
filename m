From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Thu, 24 Feb 2022 15:00:19 +0000
Message-ID: <161663.rc813965106@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc813939133@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc813939133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r813965106
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,63 @@ let
> [...]
> +      ++ lib.optional pulseSupport libpulseaudio
> +      ++ lib.optional pipewireSupport pipewire;
>  
>      configureFlags = [
> -      "CONFIG+=no-server"
> -    ];
> +      "-D server=OFF"
> +      "-D bundled-celt=ON"

Answer from one of the developers:
> It has to be version 0.7 - everything else won't work
> If your repo's celt version matches this description, that should work as well, but if the user has a different version installed, that will cause issues
> Thus, I would probably recommend sticking with the bundled option for CELT

Also, looks like they made several patches for celt 0.7.0 https://github.com/mumble-voip/celt-0.7.0/commits/5a16cda6d78cda0cd14eb13c56c65d82724842e5
