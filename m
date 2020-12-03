From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 03 Dec 2020 08:19:29 +0000
Message-ID: <103118.rc534894420@nixpkgs.nixlore.dev>
In-Reply-To: <103118.patch.67a10c88bbf0@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev> <103118.patch.67a10c88bbf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#discussion_r534894420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -15,7 +15,13 @@
>  }:
>  
>  { name ? "${args.pname}-${args.version}"
> -, cargoSha256 ? "unset"
> +
> +  # SRI hash
> +, cargoHash ? ""

This flag needs to be documented in `doc/languages-frameworks/rust.section.md`
