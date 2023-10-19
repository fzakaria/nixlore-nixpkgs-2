From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Thu, 19 Oct 2023 11:51:18 +0000
Message-ID: <246115.rc1365386371@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1365386371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  include_expr = {
> +    val = 1;
> +  };
> +
> +  include_file = writeText "libconfig-test-include" ''
> +    val=1;
> +  '';

This is a regular input-addressed derivation, which means that the output path will change whenever anything about the implementation changes, ie some updates to Nixpkgs.

You could change it to `builtins.toFile`, but that would turn it from a package attrset to a simple string with context, which I don't think is what you want to test here? Perhaps a better alternative is to make this a fixed output derivation, such as what can be done with a fetcher. That will make for unchanging output paths, as suggested by "fixed output".
