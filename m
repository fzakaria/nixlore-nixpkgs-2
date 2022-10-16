From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 14:18:01 +0000
Message-ID: <196263.rc996448406@nixpkgs.nixlore.dev>
In-Reply-To: <196263.patch.d1f673e3b629@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev> <196263.patch.d1f673e3b629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#discussion_r996448406
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18421,9 +18421,28 @@ with pkgs;
> [...]
> +
> +  ffmpeg_5-headless = callPackage ../development/libraries/ffmpeg/5.nix {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa CoreMedia VideoToolbox;
> +
> +    sdlSupport = false;
> +    vdpauSupport = false;
> +    pulseaudioSupport = false;
> +    libva = libva-minimal;

Have you tested whether libva still works?
