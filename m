From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 14:11:27 +0000
Message-ID: <108562.rc554431580@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554431580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,58 @@
> [...]
> +    linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
> +
> +    ltfat = callPackage ../development/octave-modules/ltfat {
> +      fftw = pkgs.fftw;
> +      fftwSinglePrec = pkgs.fftwSinglePrec;
> +      fftwFloat = pkgs.fftwFloat;
> +      fftwLongDouble = pkgs.fftwLongDouble;
> +      portaudio = pkgs.portaudio;

Many packages here are also used in octave's build. So we need to add a passthru to octave and use here:

```suggestion
      inherit (octave) fftw fftwSinglePrec portaudio;
      inherit (pkgs) fftwFloat;
```

As explained for other deps previously.
