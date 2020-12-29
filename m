From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: build with TLS support
Date: Tue, 29 Dec 2020 13:16:22 +0000
Message-ID: <107860.rc549700821@nixpkgs.nixlore.dev>
In-Reply-To: <107860.patch.17f33c9be14a@nixpkgs.nixlore.dev>
References: <107860@nixpkgs.nixlore.dev> <107860.patch.17f33c9be14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107860#discussion_r549700821
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -18,14 +20,17 @@ stdenv.mkDerivation rec {
>      ''}
>    '';
>  
> -  buildInputs = [ lua pkgconfig ] ++ stdenv.lib.optional (stdenv.isLinux && !stdenv.hostPlatform.isMusl) systemd;
> +  buildInputs = [ lua pkgconfig ]

Oh looks like `pkg-config`  in the wrong spot here. It belongs in `nativeBuildInputs`. Do you mind fixing that up while you're in here?
