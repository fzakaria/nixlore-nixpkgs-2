From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:17:43 +0000
Message-ID: <108562.rc558766707@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558593815@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558593815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558766707
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/tisean/default.nix b/pkgs/development/octave-modules/tisean/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";
> +    sha256 = "0nc2d9h91glxzmpizxdrc2dablw4bqhqhzs37a394c36myk4xjdv";
> +  };
> +
> +  buildInputs = [
> +    gfortran

It probably should, yes. I when writing most of these files, I was unsure of whether to use `buildInputs` or `nativeBuildInputs`. I understand that the difference comes to the issue of cross-compilation (`nativeBuildInputs` are tools that are build using the architecture of the system performing the building, which may not be the same as the system running the package/program), but am still unsure about when to make a package a `buildInput` or a `nativeBuildInput`.
