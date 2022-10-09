From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Sun, 09 Oct 2022 11:17:46 +0000
Message-ID: <194035.rc990775076@nixpkgs.nixlore.dev>
In-Reply-To: <194035.patch.2480532bd11d@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.patch.2480532bd11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r990775076
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -39,8 +39,8 @@
>              concat('opt-',
>                translate(
>                  attr[@name = 'name']/string/@value,
> -                '*&lt; >[]:',
> -                '_______'
> +                '*&lt; >[]:&quot;',
> +                '________'

This changes the identifiers, breaking inbound links. Could you remove the quotes instead of replacing them with underscores?
