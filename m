From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 00:51:59 +0000
Message-ID: <240419.rc1245965699@nixpkgs.nixlore.dev>
In-Reply-To: <240419.rc1245882994@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev> <240419.rc1245882994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#discussion_r1245965699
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

Done, thanks for catching that!
