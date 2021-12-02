From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: update support for different audio backends
Date: Thu, 02 Dec 2021 16:56:11 +0000
Message-ID: <148287.rc761289110@nixpkgs.nixlore.dev>
In-Reply-To: <148287.rc761255843@nixpkgs.nixlore.dev>
References: <148287@nixpkgs.nixlore.dev> <148287.rc761255843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148287#discussion_r761289110
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25213,6 +25213,14 @@ with pkgs;
> [...]
> +  gqrx-portaudio = callPackage ../applications/radio/gqrx {
> +    portaudioSupport = true;
> +    pulseaudioSupport = false;
> +  };
> +  gqrx-gr-audio = callPackage ../applications/radio/gqrx {
> +    portaudioSupport = false;
> +    pulseaudioSupport = false;
> +  };

gr-audio uses Gnuradio's audio backend. It still doesn't work for me on Pipewire. :-(
