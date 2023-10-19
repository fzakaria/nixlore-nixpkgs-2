From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Thu, 19 Oct 2023 13:17:47 +0000
Message-ID: <246115.rc1365519959@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1365386371@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1365386371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1365519959
X-GitHub-Login: ckiee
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

> I could make it a FOD, but I don't really see how it would help. What kind of changes to the lowlevel implementations in nixpkgs could change the hash of a static text file, without also affecting the hashes of FODs? Extra meta attributes in `writeFile`?

Apparently quite a lot:

![git blame of the writeTextFile definition](https://github.com/NixOS/nixpkgs/assets/25263210/c8885b47-fb0c-4ce9-8469-067cb13f238c)

And this did just happen: https://github.com/NixOS/nixpkgs/pull/246115#issuecomment-1763525016

edit: misread question slightly, clarified by roberth below.
