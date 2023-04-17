From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Mon, 17 Apr 2023 12:26:00 +0000
Message-ID: <226489.rc1168605763@nixpkgs.nixlore.dev>
In-Reply-To: <226489.rc1168042060@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.rc1168042060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168605763
X-GitHub-Login: hadilq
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

Those changes was in the spirit of Boy Scout Rule:

> The Boy Scouts have a rule: “Always leave the campground cleaner than you found it”

but anyway! I revert them back as you requested. check https://github.com/NixOS/nixpkgs/pull/226489/commits/398f142623dee16188587d66c83375c5fddb739c
