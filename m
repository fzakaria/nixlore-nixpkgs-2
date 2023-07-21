From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Fri, 21 Jul 2023 09:51:17 +0000
Message-ID: <244358.rc1270486875@nixpkgs.nixlore.dev>
In-Reply-To: <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1270486875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,8 +271,57 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    => { root = /.; subpath = "./."; }
> +
> +    # Nix neutralises `..` path components for all paths automatically
> +    splitRoot /foo/../bar
> +    => { root = /.; subpath = "./bar"; }
> +
> +    splitRoot "/foo/bar"
> +    => <error>

Reader will wonder what's the problem with this? Surely `/` is the root.

I think it might be sensible to treat all `"${storeDir}/${x}"` as roots, but that's a discussion for another time.
