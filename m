From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 10:46:24 +0000
Message-ID: <122322.rc632445350@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc628896940@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc628896940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632445350
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
> -  preConfigure = "sed -i 's/ginstall-info/install-info/g' doc/Makefile";
> -  installPhase = "mkdir -p $out/bin ; make PREFIX=$out install";
> +  buildInputs = [ texinfo readline texLive ];
> +
> +  preConfigure = ''
> +    sed -i 's/ginstall-info/install-info/g' doc/Makefile
> +    sed -i '/mktexlsr 2> \/dev\/null/d' Makefile
> +  '';

Haha, wow, I was staring at it for so long but I didn't see the missing quotes either. Downsides of being inside a literal string already, didn't have any extra syntax highlighting.
