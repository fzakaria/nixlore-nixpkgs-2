From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: don't check for AC_FUNC_MALLOC when cross compiling
Date: Sun, 13 Dec 2020 07:00:16 +0000
Message-ID: <106761.rc541862359@nixpkgs.nixlore.dev>
In-Reply-To: <106761.rc541711098@nixpkgs.nixlore.dev>
References: <106761@nixpkgs.nixlore.dev> <106761.rc541711098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106761#discussion_r541862359
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cifs-utils/default.nix b/pkgs/os-specific/linux/cifs-utils/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ kerberos keyutils pam talloc ];
>  
> +  patches = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ ./no-AC_FUNC_MALLOC.patch ];

It works, thank you!
