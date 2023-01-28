From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: fix cross build for 32 bit architectures
Date: Sat, 28 Jan 2023 05:46:15 +0000
Message-ID: <212760.rc1089650794@nixpkgs.nixlore.dev>
In-Reply-To: <212760.patch.af2839518ef4@nixpkgs.nixlore.dev>
References: <212760@nixpkgs.nixlore.dev> <212760.patch.af2839518ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212760#discussion_r1089650794
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -88,8 +94,7 @@ stdenv.mkDerivation rec {
>      "PREFIX=$(out)"
>      "DEFAULT_CC=cc"
>      "CROSS=${stdenv.cc.targetPrefix}"
> -    # TODO: when pointer size differs, we would need e.g. -m32

The note should be preserved, this special casing only works x86_64.
