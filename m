From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpm: fix static build
Date: Sat, 30 Apr 2022 20:13:30 +0000
Message-ID: <144909.rc862392121@nixpkgs.nixlore.dev>
In-Reply-To: <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev> <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909#discussion_r862392121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -51,13 +38,16 @@ stdenv.mkDerivation rec {
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
>      (if ncurses == null then "--without-curses" else "--with-curses")
> +    (if stdenv.hostPlatform.isStatic then "--enable-shared=no" else "--enable-shared=yes")

This doesn't seem to be necessary?

```suggestion
```
