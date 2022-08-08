From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 08 Aug 2022 18:07:30 +0000
Message-ID: <182360.rc940520852@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc939669161@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc939669161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r940520852
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +      type = nullOr singleLineStr;
> +      default = "";
> +      example = "root";
> +      description = ''
> +        User for anonymous PDF creation.
> +        An empty value disables this feature.
> +        Avoid the default value <literal>nobody</literal>
> +        as it might cause security issues.

I'm not sure what the best solution is here.  I now set the default to `root` which might annoy anonymous clients but not pose any security risk.  To avoid the `nobody` account being used, I removed the `nullOr` type.  This means one should not be able to assign print jobs to the `nobody` account unless one directly sets this option to `nobody`.

The description also no longer mentiones `nobody`.  Is it acceptable to allow the user to explicitely use the `nobody` group if s/he really wants to?
