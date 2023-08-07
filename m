From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:12:05 +0000
Message-ID: <246923.rc1285780850@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285780850
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +              default = null;
> +              example = lib.literalExpression "../html%S/%N.%S.html";
> +              description = lib.mdDoc ''
> +                A template for linked manuals (usually via the Xr macro) in HTML
> +                output. Instances of ‘%N’ and ‘%S’ are replaced with the linked
> +                manual's name and section, respectively. If no section is included,
> +                section 1 is assumed. The default is not to present a hyperlink.
> +                If two formats are given and a file %N.%S exists in the current

Does this mean it can be specified multiple times and we ought to use a list?
