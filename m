From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Fri, 14 Jul 2023 17:35:20 +0000
Message-ID: <243283.rc1263979111@nixpkgs.nixlore.dev>
In-Reply-To: <243283.patch.8f4874ca39dc@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev> <243283.patch.8f4874ca39dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#discussion_r1263979111
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -56,7 +56,7 @@ rec {
>      # binaries. The lib.rmeta object inside the ar archive should contain an
>      # .rmeta section, but it is removed. Luckily, this doesn't appear to be an
>      # issue for Rust builds produced by Nix.
> -    dontStrip = stdenv.isDarwin;
> +    dontStrip = true;

Great find. Is there a separate reason to no longer strip on Linux that can be explained in the comment?
