From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 11:56:33 +0000
Message-ID: <172225.rc900048450@nixpkgs.nixlore.dev>
In-Reply-To: <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev> <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#discussion_r900048450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -1,19 +1,36 @@
> [...]
> +    inherit version src;
> +    pname = "gnum4-doc";
> +
> +    nativeBuildInputs = [ texinfo4 ];
> +
> +    buildPhase = ''
> +      makeinfo --html --no-split doc/m4.texi
> +    '';

We can easily inline this and call it in postBuild. This would simplify this change greatly.
