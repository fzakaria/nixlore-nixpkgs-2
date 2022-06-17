From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 12:42:55 +0000
Message-ID: <172225.rc900080943@nixpkgs.nixlore.dev>
In-Reply-To: <172225.rc900048450@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev> <172225.rc900048450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#discussion_r900080943
X-GitHub-Login: KAction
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

I know. I just hoped that by moving building of documentation outside of main derivation, I would be able to work-around the issue. Not the case.
