From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Tue, 02 Feb 2021 09:12:43 +0000
Message-ID: <108191.rc568437225@nixpkgs.nixlore.dev>
In-Reply-To: <108191.patch.17fafad9062a@nixpkgs.nixlore.dev>
References: <108191@nixpkgs.nixlore.dev> <108191.patch.17fafad9062a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108191#discussion_r568437225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    atk glibc gdk-pixbuf stdenv.cc.cc ffmpeg
> +    libav_0_8 gtk3 libXtst

I doubt we need both `ffmpeg` and `libav_0_8`.
Also, shouldn't `glibc` and `stdenv.cc.cc` automatically be added by `stdenv.mkDerivation`?
