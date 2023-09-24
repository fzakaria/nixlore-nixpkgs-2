From: "Pegasust" <Pegasust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Sun, 24 Sep 2023 23:20:21 +0000
Message-ID: <257003.rc1335260564@nixpkgs.nixlore.dev>
In-Reply-To: <257003.rc1335248174@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev> <257003.rc1335248174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#discussion_r1335260564
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -428,6 +429,34 @@ with prev;
> [...]
> +  });
> +
> +  lpeg = prev.lpeg.overrideAttrs (oa: {
> +    postInstall = ''
> +      mkdir -p $out/lib
> +      cp -r ${final.liblpeg}/lib/* $out/lib/
> +    '';
> +  });

This is indeed needed for Neovim to only bump nixpkgs up. We could just not override lpeg and have neovim's `buildInputs` contain `liblpeg` explicitly
