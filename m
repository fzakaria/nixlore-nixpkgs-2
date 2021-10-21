From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Thu, 21 Oct 2021 18:37:48 +0000
Message-ID: <142415.rc733951489@nixpkgs.nixlore.dev>
In-Reply-To: <142415.rc733216647@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.rc733216647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r733951489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -8,6 +8,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0sq6g3xaxw388akws6qrllp3kp2sxgk2dv4j79k6mm52rnihrnv8";
>    };
>  
> +  patches = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

I would search for the place where isLinux and isDarwin is defined and just add it there.
