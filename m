From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Thu, 28 Apr 2022 14:06:07 +0000
Message-ID: <170535.rc860934961@nixpkgs.nixlore.dev>
In-Reply-To: <170535.patch.8410b41acb4b@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev> <170535.patch.8410b41acb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#discussion_r860934961
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -1,40 +1,45 @@
> [...]
>      ++ lib.optional pulseSupport libpulseaudio
>      ++ lib.optionals stdenv.isDarwin [ CoreServices AudioUnit AudioToolbox ];
>  
> -  NIX_LDFLAGS = toString (
> -    lib.optional alsaSupport "-lasound"
> -    ++ lib.optional pulseSupport "-lpulse");
> +  cmakeFlags = [
> +    # Enables building with DBus & PipeWire alongside ALSA & PulseAudio.

What it actually does is links the libraries instead of using dlopen (so you don't need to manually link every library wit NIX_LDFLAGS)
