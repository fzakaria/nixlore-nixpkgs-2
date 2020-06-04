From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 16:24:25 +0000
Message-ID: <89408.rc435387761@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc435029890@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc435029890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435387761
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "libucl";
> +  version = "0.8.1";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ pkgconfig autoconf automake libtool ];

Interesting! I started with this, but the build did not go through. I think that was because the configuration script wasn't called, the Makefile not generated, and in the end, the build phase did nothing. I'll try again.
