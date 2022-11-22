From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 2.3.0 -> 3.0.1
Date: Tue, 22 Nov 2022 13:08:03 +0000
Message-ID: <202340.rc1029305853@nixpkgs.nixlore.dev>
In-Reply-To: <202340.rc1029303445@nixpkgs.nixlore.dev>
References: <202340@nixpkgs.nixlore.dev> <202340.rc1029303445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202340#discussion_r1029305853
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -2,44 +2,62 @@
> [...]
> -, pkg-config
> +, libffi
> +, libxml2
> +, CoreFoundation
> +, SystemConfiguration
> +, Security
> +, withLLVM ? (stdenv.isLinux || stdenv.isDarwin) && stdenv.isx86_64
> +, withSinglepass ? (stdenv.isLinux || stdenv.isDarwin) && stdenv.isx86_64

Further relaxed the guard according to https://docs.wasmer.io/ecosystem/wasmer/wasmer-features#compiler-support-by-chipset
