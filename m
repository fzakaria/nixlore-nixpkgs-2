From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Thu, 18 Mar 2021 22:27:35 +0000
Message-ID: <115422.rc597284192@nixpkgs.nixlore.dev>
In-Reply-To: <115422.rc597001589@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.rc597001589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r597284192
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

Ah. I can do `ln -s ${env}/bin/${env.name} $out/bin/shticker_book_unwritten`, which I like much better. :smile: What do you think?
