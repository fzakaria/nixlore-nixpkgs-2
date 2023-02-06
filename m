From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20230203 -> 20230206
Date: Mon, 06 Feb 2023 23:18:31 +0000
Message-ID: <215006.rc1098017823@nixpkgs.nixlore.dev>
In-Reply-To: <215006.patch.2fbc73fa6378@nixpkgs.nixlore.dev>
References: <215006@nixpkgs.nixlore.dev> <215006.patch.2fbc73fa6378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215006#discussion_r1098017823
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,14 +1,24 @@
> [...]
> +  # required for package to build on `x86_64-darwin`.
> +  clang = clang_14.override {
> +    bintools = stdenv.cc.bintools.override { libc = Libsystem; };
> +    libc = Libsystem;
> +  };
> +in
> +
> +(if stdenv.isDarwin then overrideCC stdenv clang else stdenv).mkDerivation rec {

Or just clang14Stdenv? This looks over complicated.
