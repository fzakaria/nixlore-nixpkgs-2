From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: don't strip bootstrap on darwin
Date: Thu, 20 Oct 2022 02:42:47 +0000
Message-ID: <196815.rc1000090127@nixpkgs.nixlore.dev>
In-Reply-To: <196815.rc1000064184@nixpkgs.nixlore.dev>
References: <196815@nixpkgs.nixlore.dev> <196815.rc1000064184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196815#discussion_r1000090127
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -52,6 +52,12 @@ rec {
>        # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
>      '';
>  
> +    # The strip tool in cctools 973.0.1 and up appears to break rlibs in the
> +    # binaries. The lib.rmeta object inside the ar archive should contain an
> +    # .rmeta section, but it is removed. Luckily, this doesn't appear to be an
> +    # issue for Rust builds produced by Nix.

For extra posterity, the PR that added the line linked above: 
- https://github.com/NixOS/nixpkgs/pull/34227
