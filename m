From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:32:49 +0000
Message-ID: <182360.rc939668857@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939668857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +    '';
> +  };
> +
> +  # wrapped cups-pdf package that uses the suid wrapper
> +  wrapped = pkgs.buildEnv {
> +    name = "${pkgs.cups-pdf-to-pdf.name}-wrapped";
> +    # using wrapper as first path ensures the wrapper is used
> +    paths = [ wrapper pkgs.cups-pdf-to-pdf ];

```suggestion
    paths = [ cups-pdf-to-pdf-wrapper pkgs.cups-pdf-to-pdf ];
```
