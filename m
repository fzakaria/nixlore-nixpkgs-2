From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 15 Oct 2021 02:48:11 +0000
Message-ID: <133984.rc729486709@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.8b842173d0e6@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.8b842173d0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r729486709
X-GitHub-Login: tomberek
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

What is happening here? Is this for the `somethingsrht::setting` options?
