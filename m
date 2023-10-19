From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Thu, 19 Oct 2023 12:10:43 +0000
Message-ID: <246115.rc1365407997@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1365386371@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1365386371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1365407997
X-GitHub-Login: h7x4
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

The intent of the test is to verify that the output of having files in `_includes` (which are most likely to be nix store paths) are accepted as valid config by the upstream library.

I could make it a FOD, but I don't really see how it would help. What kind of changes to the lowlevel implementations in nixpkgs could change the hash of a static text file, without also affecting the hashes of FODs? Extra meta attributes in `writeFile`?
