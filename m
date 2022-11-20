From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 20 Nov 2022 21:59:23 +0000
Message-ID: <182360.rc1027360380@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1027360380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,180 @@
> [...]
> +      example = "\${HOME}/cups-pdf";
> +      description = lib.mdDoc "output directory";
> +    };
> +    options.AnonDirName = lib.mkOption {
> +      type = lib.types.nullOr lib.types.singleLineStr;
> +      default = "/var/spool/cups-pdf-${name}/anonymous";
> +      defaultText = "/var/spool/cups-pdf-{instance-name}/anonymous";
> +      example = "/tmp";

/tmp is a bad example. We should suggest something under /var/lib.
