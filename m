From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.93 -> 4.94
Date: Sun, 19 Jul 2020 07:58:30 +0000
Message-ID: <93356.rc456875787@nixpkgs.nixlore.dev>
In-Reply-To: <93356.patch.0a998fcdfccb@nixpkgs.nixlore.dev>
References: <93356@nixpkgs.nixlore.dev> <93356.patch.0a998fcdfccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93356#discussion_r456875787
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/exim/default.nix b/pkgs/servers/mail/exim/default.nix
> @@ -92,11 +92,11 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = {
> +  meta = with stdenv.lib; {
>      homepage = "http://exim.org/";
>      description = "A mail transfer agent (MTA)";
> -    license = stdenv.lib.licenses.gpl3;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = [ stdenv.lib.maintainers.tv ];
> +    license = with licenses; [ gpl3 ];

It's a single license, so no need to use a list. Also, the NOTICE file included with exim states that the software falls under the GPLv2 or later.

```suggestion
    license = licenses.gpl2Plus;
```
