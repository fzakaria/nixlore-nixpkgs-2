From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Sat, 19 Nov 2022 21:45:54 +0000
Message-ID: <200470.rc1027147219@nixpkgs.nixlore.dev>
In-Reply-To: <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1027147219
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -225,31 +354,89 @@ fn main() -> anyhow::Result<()> {
> [...]
> +                    .args([
> +                        "--sort=name",
> +                        "--mtime=0",
> +                        "--owner=0",
> +                        "--group=0",
> +                        "--numeric-owner",
> +                        "--format=gnu",
> +                        "--use-compress-program=gzip -n",

I think I can actually make this two lines, which would probably read better.
