From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: Fix windows build
Date: Sat, 16 Sep 2023 03:42:16 +0000
Message-ID: <252982.rc1327897372@nixpkgs.nixlore.dev>
In-Reply-To: <252982.rc1314008159@nixpkgs.nixlore.dev>
References: <252982@nixpkgs.nixlore.dev> <252982.rc1314008159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252982#discussion_r1327897372
X-GitHub-Login: Artturin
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

Can you substituteInPlace WINDOWS to Windows in postPatch and add a comment that upstream is wrong.
