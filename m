From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoken: fix cross compilation
Date: Sat, 18 Dec 2021 16:26:12 +0000
Message-ID: <150949.rc771841634@nixpkgs.nixlore.dev>
In-Reply-To: <150949.patch.93b292f6dd17@nixpkgs.nixlore.dev>
References: <150949@nixpkgs.nixlore.dev> <150949.patch.93b292f6dd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150949#discussion_r771841634
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/stoken/default.nix b/pkgs/tools/security/stoken/default.nix
> @@ -20,9 +20,8 @@ stdenv.mkDerivation rec {
>      autoconf
>    '';
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config autoconf automake libtool ];

you can add `strictDeps = true` to prevent unintentional regression.
