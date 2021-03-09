From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Tue, 09 Mar 2021 22:39:47 +0000
Message-ID: <115012.rc590786167@nixpkgs.nixlore.dev>
In-Reply-To: <115012.rc586733345@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.rc586733345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r590786167
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +    # On Hydra this makes installation fail (sometimes?),
> +    # and nix store doesn't allow such fancy permission bits anyway.
> +    ''
> +      substituteInPlace Makefile.in --replace '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
> +    '';
> +
> +  nativeBuildInputs = [ pkg-config ]
> +    ++ optional withKerberos pkgs.kerberos.dev

Could you also check if the .dev is not needed? I think build inputs use the .dev output by default.
