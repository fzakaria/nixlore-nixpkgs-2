From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Mon, 12 Sep 2022 08:52:46 +0000
Message-ID: <190796.rc968152695@nixpkgs.nixlore.dev>
In-Reply-To: <190796.patch.e94c4fa3eaac@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev> <190796.patch.e94c4fa3eaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#discussion_r968152695
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -136,6 +136,9 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +
> +    substituteInPlace compiler/rustc_target/src/spec/linux_musl_base.rs \

Could make this conditional to `stdenv.hostPlatform.isMusl` too, since otherwise it changes the behavior for people using the pkgsStatic.buildPackages.rustc manually. They would now have to manually set `+crt-static` to get a static binary, which they might not expect since upstream is explicitly keeping the default.
