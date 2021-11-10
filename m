From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-resampler: fix build for aarch64
Date: Wed, 10 Nov 2021 01:25:38 +0000
Message-ID: <145259.rc746175630@nixpkgs.nixlore.dev>
In-Reply-To: <145259.rc746160310@nixpkgs.nixlore.dev>
References: <145259@nixpkgs.nixlore.dev> <145259.rc746160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145259#discussion_r746175630
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/zita-resampler/default.nix b/pkgs/development/libraries/audio/zita-resampler/default.nix
> @@ -15,7 +15,10 @@ stdenv.mkDerivation rec {
>  
>    patchPhase = ''
>      cd source
> -    sed -e "s@ldconfig@@" -i Makefile
> +    substituteInPlace Makefile \
> +      --replace 'ldconfig' "" \
> +      --replace '-march=native' "" \
> +      --replace '-DENABLE_SSE2' ""

Certainly sse2 should be present for all x86_64 machines, but I was thinking that the compiler would set this automatically. Thinking again, I'm not sure this is a standard flag so should probably turn it back on for x86_64 :+1:
