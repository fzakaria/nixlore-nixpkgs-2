From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 08 Aug 2022 17:06:17 +0000
Message-ID: <182360.rc940470203@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc939668614@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc939668614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r940470203
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +
> +  inherit (lib.attrsets) filterAttrs getAttr mapAttrs mapAttrsToList;
> +  inherit (lib.meta) getExe;
> +  inherit (lib.modules) mkAfter mkDefault mkIf;
> +  inherit (lib.options) literalExpression mkEnableOption mkOption;
> +  inherit (lib.strings) concatStrings;
> +  inherit (lib.trivial) pipe;
> +  inherit (lib.types) attrsOf int lines nullOr oneOf package path singleLineStr str submodule;

I try to avoid `with` whereever possible (similar to wildcard imports in Python), so I added `lib.` prefixes.
