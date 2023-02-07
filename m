From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20230203 -> 20230206
Date: Tue, 07 Feb 2023 00:59:51 +0000
Message-ID: <215006.rc1098069545@nixpkgs.nixlore.dev>
In-Reply-To: <215006.rc1098017823@nixpkgs.nixlore.dev>
References: <215006@nixpkgs.nixlore.dev> <215006.rc1098017823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215006#discussion_r1098069545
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

@wegank as you are more familiar with the darwin things, can you provide some opinions?
