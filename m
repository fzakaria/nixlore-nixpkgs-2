From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: don't strip bootstrap on darwin
Date: Thu, 20 Oct 2022 05:23:52 +0000
Message-ID: <196815.rc1000154961@nixpkgs.nixlore.dev>
In-Reply-To: <196815.rc1000064184@nixpkgs.nixlore.dev>
References: <196815@nixpkgs.nixlore.dev> <196815.rc1000064184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196815#discussion_r1000154961
X-GitHub-Login: stephank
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

Ah, I didn't know about `stripDebugList`, so didn't find it. I suppose `dontStrip` is still correct here, the bootstrap doesn't appear to split outputs.

I wonder if we will run into this again when we try to build crates individually, though. I guess this is only an issue for rustc itself because it's the only package to ship rlibs?
