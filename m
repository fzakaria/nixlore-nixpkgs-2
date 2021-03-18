From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Thu, 18 Mar 2021 22:02:14 +0000
Message-ID: <115422.rc597272181@nixpkgs.nixlore.dev>
In-Reply-To: <115422.rc597001589@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.rc597001589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r597272181
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ln -s ${env}/bin/* $out/bin/shticker_book_unwritten

I'm not sure I understand what the problem is. :confused:

The `buildFHSUserEnv` step effectively wraps the launcher in an FHS chroot with the dependencies necessary to download and launch the game (which expects a typical FHS environment). The `postInstall` just links the wrapped binary from the `buildFHSUserEnv` step into the final derivation output.

Would `ln -s ${env}/bin/${pname}-env-${version} $out/bin/shticker_book_unwritten` be better since it's clear that a file is being linked to another file?
