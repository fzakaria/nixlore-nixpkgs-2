From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenukum: init at 0.3.5
Date: Fri, 01 Jan 2021 00:43:33 +0000
Message-ID: <106674.rc550712392@nixpkgs.nixlore.dev>
In-Reply-To: <106674.patch.ac47ac9cb72b@nixpkgs.nixlore.dev>
References: <106674@nixpkgs.nixlore.dev> <106674.patch.ac47ac9cb72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106674#discussion_r550712392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freenukum/default.nix b/pkgs/games/freenukum/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/fonts/truetype/dejavu
> +    ln -sf \
> +      ${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf \
> +      $out/share/fonts/truetype/dejavu/DejaVuSans.ttf
> +    mkdir -p $out/share/doc/freenukum
> +    install -Dm644 README.md CHANGELOG.md COPYING $out/share/doc/freenukum/
> +    install -Dm644 doc/freenukum.6 $out/share/man/man6/freenukum.6

Please use installManPage.
