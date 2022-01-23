From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: make libpulseaudio a dependency by default
Date: Sun, 23 Jan 2022 10:06:27 +0000
Message-ID: <156243.rc790254019@nixpkgs.nixlore.dev>
In-Reply-To: <156243.patch.cc99e7fe7d7a@nixpkgs.nixlore.dev>
References: <156243@nixpkgs.nixlore.dev> <156243.patch.cc99e7fe7d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156243#discussion_r790254019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -28,7 +28,7 @@
>  , curl
>  , lzo
>  , sfml
> -, libpulseaudio ? null
> +, libpulseaudio ? libpulseaudio

`null` is only a fallback value – unless explicitly overridden, `calllPackage` function will pass in the library as `libpulseaudio`. So this patch does not really do anything.
