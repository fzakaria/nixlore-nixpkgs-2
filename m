From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: enable 32bit support
Date: Sun, 28 Aug 2022 20:52:21 +0000
Message-ID: <188699.rc956780372@nixpkgs.nixlore.dev>
In-Reply-To: <188699.rc956778412@nixpkgs.nixlore.dev>
References: <188699@nixpkgs.nixlore.dev> <188699.rc956778412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188699#discussion_r956780372
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
> @@ -22,8 +23,27 @@ stdenv.mkDerivation rec {
> [...]
> +    libGL
> +    libX11
> +    vulkan-headers
> +    vulkan-loader
> +    wayland
> +  ]
> +  ++ lib.optionals (!stdenv.isi686) [
> +    obs-studio

Correct. I think that's obvious because it's behind the same guard.
