From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: Add keyutils
Date: Thu, 08 Jul 2021 22:08:16 +0000
Message-ID: <129631.rc666548465@nixpkgs.nixlore.dev>
In-Reply-To: <129631.rc666285267@nixpkgs.nixlore.dev>
References: <129631@nixpkgs.nixlore.dev> <129631.rc666285267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129631#discussion_r666548465
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -14,8 +14,8 @@ let archString = if stdenv.isAarch64 then "arm64"
>      platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
>                       else if stdenv.isLinux then "LD_LIBRARY_PATH"
>                       else throw "unsupported platform";
> -                     libraries = [ libunwind libuuid icu curl openssl_1_1 ] ++
> -                       (if stdenv.isLinux then [ pam lttng-ust ] else [ darwin.Libsystem ]);
> +    libraries = [ libunwind libuuid icu curl openssl_1_1 ] ++
> +                  (if stdenv.isLinux then [ pam lttng-ust keyutils ] else [ darwin.Libsystem ]);

Thanks, I made the rest of the indentation less extreme as well.
