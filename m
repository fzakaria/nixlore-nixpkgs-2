From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: Fix windows build
Date: Sun, 03 Sep 2023 23:01:28 +0000
Message-ID: <252982.rc1314330001@nixpkgs.nixlore.dev>
In-Reply-To: <252982.rc1314008159@nixpkgs.nixlore.dev>
References: <252982@nixpkgs.nixlore.dev> <252982.rc1314008159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252982#discussion_r1314330001
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -1,24 +1,34 @@
> [...]
> +
>    makeFlags = [
>      "PREFIX=${placeholder "out"}"
>      "LDCONFIG=true"
>      "ARCH=${stdenv.hostPlatform.uname.processor}"
>      "SYS=${stdenv.hostPlatform.uname.system}"
> -  ];
> +  ] ++ lib.optional stdenv.hostPlatform.isWindows "SYS=WINDOWS"; # It must be capitalized

`pkgsCross.mingw32.stdenv.hostPlatform.uname.system` gives `"Windows"`, but upstream expects `"WINDOWS"`, see https://github.com/wcohen/libpfm4/blob/70b5b4c82912471b43c7ddf0d1e450c4e0ef477e/config.mk#L251-L253 (mirror)
