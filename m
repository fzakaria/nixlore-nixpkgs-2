From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra's /nix/store appears to be in a bad state
Date: Thu, 31 Mar 2022 03:20:43 +0000
Message-ID: <166481.c1084030658@nixpkgs.nixlore.dev>
In-Reply-To: <166481@nixpkgs.nixlore.dev>
References: <166481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166481#issuecomment-1084030658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, hydra definitely has a corrupted (truncated, actually) build output here.

Could somebody please manually `nix-store --delete /nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45` on hydra so it will rebuild?

Correct build:

```
nix@moore:~$ find /nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.so.1
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.so
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.so.0
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.so
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.so.1.2.13
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.so.0.0.7
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.la
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.la
```

Hydra:

```
nix@ostraka:~$ nix copy --from https://cache.nixos.org /nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45 --no-check-sigs
nix@ostraka:~$ find /nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.a
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.la
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.a
/nix/store/g6281b1ls9xkcyzc530x33z1987h2qqm-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcreposix.la
```
