From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 20:11:37 +0000
Message-ID: <152021.rc775633081@nixpkgs.nixlore.dev>
In-Reply-To: <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775633081
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  # fake build to pre-download deps into fixed-output derivation
> +  # Taken from mindustry derivation.
> +  deps = stdenv.mkDerivation {
> +    pname = "${pname}-deps";
> +    inherit version src;
> +
> +    nativeBuildInputs = [ gradle perl ];

Here's where it needs `xcbuild`
