From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Sun, 16 Apr 2023 22:31:44 +0000
Message-ID: <226489.rc1168042060@nixpkgs.nixlore.dev>
In-Reply-To: <226489.r1387078299@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.r1387078299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168042060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
> @@ -4,7 +4,10 @@ deployAndroidPackage {
>    inherit package os;
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
> -  buildInputs = lib.optionals (os == "linux") [ pkgs.glibc pkgs.zlib pkgs.ncurses5 pkgsi686Linux.glibc pkgsi686Linux.zlib pkgsi686Linux.ncurses5 pkgs.libcxx ];
> +  buildInputs = lib.optionals (os == "linux") (
> +    (with pkgs; [ glibc zlib ncurses5 stdenv.cc.cc ])
> +    ++ (with pkgsi686Linux; [ glibc zlib ncurses5 ])
> +  );

Likewise; this looks like it's just a formatting change (I think?).  Please put it in a separate PR.
