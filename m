From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 21 Aug 2023 07:58:45 +0000
Message-ID: <246115.rc1299743547@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1295868791@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1295868791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1299743547
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  libconfig-validator = runCommandCC "libconfig-validator"
> +    {
> +      buildInputs = [ libconfig ];
> +    }
> +    ''
> +      $CC -lconfig -x c - -o "$out" ${./validator.c}
> +    '';

> Turns these into proper packages.

This would certainly make it easier to run the update script, but the packages themselves are a bit weird to use standalone. Maybe if we clean up the cli interface a bit?

> making commands like these official.

I'm a bit unsure about what you mean here. libconfig doesn't seem to have any existing cli interface, it's just a library and nothing more. Are you proposing we ask whether they'd be interested in making a cli interface to host the `validate` command?

I think I'll use `buildPackages` for now. Might move it later.
