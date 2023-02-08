From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Wed, 08 Feb 2023 08:23:30 +0000
Message-ID: <214929.rc1099797186@nixpkgs.nixlore.dev>
In-Reply-To: <214929.patch.476d2bc651b7@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.patch.476d2bc651b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1099797186
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -15,12 +21,24 @@ stdenv.mkDerivation rec {
> [...]
> +      "-DLASTLOG_SUPPORT=OFF"
> +    ];
> +
>    meta = with lib; {
>      description = "OS independent and secure pty/tty and utmp/wtmp/lastlog";
>      homepage = "http://dist.schmorp.de/libptytty";
>      maintainers = with maintainers; [ rnhmjoj ];
>      platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```
If this indeed only works on linux.
(The description says OS independent, what OS exactly?)
