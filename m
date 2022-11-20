From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 20 Nov 2022 21:58:09 +0000
Message-ID: <182360.rc1027360228@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1027360228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  # wrapped cups-pdf package that uses the suid wrapper
> +  cups-pdf-wrapped = pkgs.buildEnv {
> +    name = "${pkgs.cups-pdf-to-pdf.name}-wrapped";
> +    # using the wrapper as first path ensures it is used
> +    paths = [ cups-pdf-wrapper pkgs.cups-pdf-to-pdf ];
> +    ignoreCollisions = true;
> +  };

same here
