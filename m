From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpm: fix static build
Date: Thu, 11 Nov 2021 13:32:25 +0000
Message-ID: <144909.rc747501737@nixpkgs.nixlore.dev>
In-Reply-To: <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev> <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909#discussion_r747501737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -51,13 +38,15 @@ stdenv.mkDerivation rec {
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
>      (if ncurses == null then "--without-curses" else "--with-curses")

```suggestion
    (if withNcurses then "--without-curses" else "--with-curses")
```
