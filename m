From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: update support for different audio backends
Date: Thu, 02 Dec 2021 16:17:44 +0000
Message-ID: <148287.rc761253808@nixpkgs.nixlore.dev>
In-Reply-To: <148287.patch.0f2403662bd7@nixpkgs.nixlore.dev>
References: <148287@nixpkgs.nixlore.dev> <148287.patch.0f2403662bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148287#discussion_r761253808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
> @@ -49,7 +51,20 @@ gnuradio3_8Minimal.pkgs.mkDerivation rec {
> [...]
> +      audioBackend =
> +        if pulseaudioSupport
> +        then "Pulseaudio"
> +        else if portaudioSupport
> +        then "Portaudio"
> +        else "Gr-audio";
> +    in [
> +      "-DLINUX_AUDIO_BACKEND=${audioBackend}"

Based on this code it seems the support is mutually exclusive? If so it's probably a good idea to add an assert for that next to the other asserts above?
