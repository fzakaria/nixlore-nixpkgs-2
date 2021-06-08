From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 15:20:47 +0000
Message-ID: <126145.rc647548423@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647222041@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647222041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647548423
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, docbook5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "survex";
> +  version = "1.2.44";
> +
> +  nativeBuildInputs = [ docbook5 x11 libGL libGLU docbook2x autoreconfHook pkg-config wxGTK30-gtk3 ffmpeg proj python (perl532.withPackages (perlPackages: with perlPackages; [ LocalePO ] )) ];

Probably most of them. I did not understand the distinction between `nativeBuildInputs` and `buildInputs`, now that I do I will correct this.
