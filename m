From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.atril: add support for more filetypes
Date: Sat, 25 Jul 2020 23:06:54 +0000
Message-ID: <93851.rc460455382@nixpkgs.nixlore.dev>
In-Reply-To: <93851.patch.de98a638213a@nixpkgs.nixlore.dev>
References: <93851@nixpkgs.nixlore.dev> <93851.patch.de98a638213a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93851#discussion_r460455382
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
> @@ -26,6 +47,18 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  configureFlags = [
> +    (optionals (enableDjvu) "--enable-djvu")
> +    (optionals (enableEpub) "--enable-epub")
> +    (optionals (enablePostScript) "--enable-ps")
> +    (optionals (enableXps) "--enable-xps")
> +    (optionals (enableImages) "--enable-pixbuf")
>    ];

Again `optionals` should not be used inside a list, but apeended.
