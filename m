From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:00:47 +0000
Message-ID: <133984.rc776107795@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc729486709@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc729486709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776107795
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -20,7 +20,7 @@
>        <title>Configuration Options</title>
>        <variablelist xml:id="configuration-variable-list">
>          <xsl:for-each select="attrs">
> -          <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'))" />
> +          <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'), ':', '_'))" />

`:` are replaced by `_` in option names to avoid generating invalid XML. Yes it's due to some sourcehut settings containing colons.
