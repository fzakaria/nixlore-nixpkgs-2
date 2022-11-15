From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Tue, 15 Nov 2022 13:43:53 +0000
Message-ID: <200470.rc1022803145@nixpkgs.nixlore.dev>
In-Reply-To: <200470.rc1022770938@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.rc1022770938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1022803145
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -195,6 +298,16 @@ fn main() -> anyhow::Result<()> {
>          process::exit(1);
>      }
> 
> +    if args[1] == "--fixup-lockfile" {
> +        if let Some(fixed) = fixup_lockfile(serde_json::from_str(&args[2])?)? {

That's expected, due to how npm processes Git dependencies.
