From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 10:32:02 +0000
Message-ID: <122322.rc632438387@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc628896940@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc628896940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632438387
X-GitHub-Login: xworld21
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

I am very sorry about that, I missed two single quotes (after `/man` and `/info`). That should fix the issue I hope.

> How would I replace the /d variant of sed by substituteInPlace? I don't see any --delete or similar option in the docs?

I would either replace `mktexlsr` with `true`, or with `# mktexlsr`. Indeed there is no delete option.
