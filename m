From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] put all option docs build flavors on equal footing
Date: Wed, 08 Dec 2021 19:51:19 +0000
Message-ID: <147265.rc765198114@nixpkgs.nixlore.dev>
In-Reply-To: <147265.rc765194111@nixpkgs.nixlore.dev>
References: <147265@nixpkgs.nixlore.dev> <147265.rc765194111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147265#discussion_r765198114
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -189,7 +189,7 @@
>    </xsl:template>
> 
> -  <xsl:template match="derivation">
> +  <xsl:template match="attrs[attr[@name = '_type' and string[@value = 'derivation']]]">

nix xml makes a distinction between derivations and attrsets, but json can't. to get around this we instead format derivations as a `_type`d special value [here](https://github.com/NixOS/nixpkgs/pull/147265/files#diff-4c65d574d229ffeb758cacc30d672f561e289a3c8a3248c198e86331a3dae168R35), like options and examples are handled already
