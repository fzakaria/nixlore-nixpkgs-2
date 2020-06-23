From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Tue, 23 Jun 2020 22:35:05 +0000
Message-ID: <91255.rc444545529@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc443264790@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc443264790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444545529
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    chmod a+x ILSpy
> +    mkdir -p $out/bin
> +    mv * $out/bin
> +
> +    wrapProgram $out/bin/ILSpy \
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath libs}"

Added one in https://github.com/NixOS/nixpkgs/pull/91255/commits/e85a1c107dc636a4f508ad13ac78f20121fbd13d but tbh I have no idea what I'm doing here... I use i3 so it's been many years since I even consumed these things I think.
