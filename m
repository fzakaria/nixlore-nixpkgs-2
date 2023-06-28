From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Wed, 28 Jun 2023 22:27:25 +0000
Message-ID: <240419.rc1245886781@nixpkgs.nixlore.dev>
In-Reply-To: <240419.rc1245882994@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev> <240419.rc1245882994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#discussion_r1245886781
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -182,6 +182,15 @@ fn main() -> anyhow::Result<()> {
>          process::exit(1);
>      }
> 
> +    if let Ok(jobs) = env::var("NUM_JOBS") {

~~I thought stdenv set both, and figured this was a more general-use variable (I think `buildRustPackage` stuff uses `NUM_JOBS` too, but I'd have to double check when I'm not on mobile). I'm happy to change it if you want, though, since I don't feel particularly strongly on it~~

Edit: Nope I got it backwards. Yeah I'll change this to `NIX_BUILD_CORES` when I'm back at my computer
