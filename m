From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sccache: 0.19.0 -> 0.21.0, enable tests, modernize
Date: Sun, 13 Dec 2026 13:34:39 +0000
Message-ID: <601084.rc4904323033@nixpkgs.nixlore.dev>
In-Reply-To: <601084.patch.caf7e334fa47@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev> <601084.patch.caf7e334fa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084#discussion_r4904323033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213133439.JzNZy_FNF1QQYahbt-y5CbikuIClUdoG5kkTNBjXcNw@z>

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    version = "0.21.0";
>    pname = "sccache";
>  
> +  __structuredAttrs = true;

As requested before IIRC, don't add more attributes between `version` and `src`'s `hash` - we want changes to both attributes to stay in the same git diff hunks.
