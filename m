From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 15:45:19 +0000
Message-ID: <244358.rc1268272797@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268268414@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268268414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268272797
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,46 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    splitRoot /foo/bar
> +    => { root = /.; subpath = "./foo/bar"; }
> +    splitRoot /.
> +    => { root = /.; subpath = "./."; }
> +    # Nix neutralises `..` path components for all paths automatically
> +    splitRoot /foo/../bar
> +    => { root = /.; subpath = "./bar"; }
> +  */

That's only an internal function though
