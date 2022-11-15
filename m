From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Tue, 15 Nov 2022 23:57:33 +0000
Message-ID: <200470.rc1023371611@nixpkgs.nixlore.dev>
In-Reply-To: <200470.rc1022770938@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.rc1022770938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1023371611
X-GitHub-Login: reckenrode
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

That’s what I expected (hence the quotes). I was going to ask if it’s possible to change the location of the temporary directory, but it appears that it’s hardcoded as a child of `_cacache`.

Anyway, thanks for your work on this. Everything else seems to be working good now with my nix-foundryvtt derivation.
