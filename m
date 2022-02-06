From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 21:02:00 +0000
Message-ID: <143134.rc800232723@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800232723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +
> +    ensureDomainName = lib.mkOption {
> +      description = ''
> +        The domain_name that Kanidm manages. It must be a descendant or equal to the domain
> +        specified in settings.origin. It is always set when the server starts up.
> +        While in theory it could be changed later, you should carefully consider these
> +        warnings:
> +        <link xlink:href="https://kanidm.github.io/kanidm/administrivia.html#rename-the-domain"/>

```suggestion
        The <literal>domain_name</literal> that Kanidm manages. Must be below or equal to the domain
        specified in <literal>serverSettings.origin</literal>. Will always be set when the server starts up.
        
        While it is possible to change this setting later, conider the warnings in the
        <link xlink:href="https://kanidm.github.io/kanidm/administrivia.html#rename-the-domain">relevant documentation</link>.
```
