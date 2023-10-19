From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Thu, 19 Oct 2023 16:07:30 +0000
Message-ID: <246115.rc1365798910@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1365386371@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1365386371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1365798910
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

> What kind of changes to the lowlevel implementations in nixpkgs could change the hash of a static text file

None. The _contents_ of the _output_ of `writeTextFile` is very very stable, which is why you want a content-addressed output instead of an input addressed output. By making it a fixed-output derivation that's exactly what you get. It shields you from the many obscure changes that happen to the derivation closure.

How output path hashes are derived would be a good topic for an explanation, but what we have now is reference docs, https://nixos.org/manual/nix/stable/language/advanced-attributes.html?highlight=outputHash#adv-attr-outputHash
