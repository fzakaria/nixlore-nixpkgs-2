From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpm: remove ncurses null override
Date: Sat, 30 Jul 2022 03:10:54 +0000
Message-ID: <183810.rc933723130@nixpkgs.nixlore.dev>
In-Reply-To: <183810.patch.ad5b9419dcd4@nixpkgs.nixlore.dev>
References: <183810@nixpkgs.nixlore.dev> <183810.patch.ad5b9419dcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183810#discussion_r933723130
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
> -    (if ncurses == null then "--without-curses" else "--with-curses")
> +    (if withNcurses then "--without-curses" else "--with-curses")

```suggestion
    (if withNcurses then "--with-curses" else "--without-curses")
```
