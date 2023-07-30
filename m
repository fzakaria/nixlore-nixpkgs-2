From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add man pages
Date: Sun, 30 Jul 2023 16:38:13 +0000
Message-ID: <218561.rc1278590098@nixpkgs.nixlore.dev>
In-Reply-To: <218561.patch.614b63922b6f@nixpkgs.nixlore.dev>
References: <218561@nixpkgs.nixlore.dev> <218561.patch.614b63922b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218561#discussion_r1278590098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -136,6 +136,14 @@ in {
>      dontStrip = false;
>      extraMeta.platforms = lib.platforms.linux;
>      extraMakeFlags = [ "HOST_TOOLS_ALL=y" "CROSS_BUILD_TOOLS=1" "NO_SDL=1" "tools" ];
> +
> +    outputs = [ "out" "man" ];
> +
> +    postInstall = ''
> +      mkdir -p $man/share/man/man1

How about using `installManPage doc/*.1`? From setup hook `installShellFiles`.
