From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 13:54:44 +0000
Message-ID: <165883.rc835911366@nixpkgs.nixlore.dev>
In-Reply-To: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835911366
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +        description = ''
> +          Protocol to use. One of <literal>anyconnect</literal>,
> +          <literal>array</literal>, <literal>nc</literal>,
> +          <literal>pulse</literal>, <literal>gp</literal>,
> +          <literal>f5</literal> and <literal>fortinet</literal>
> +        '';
> +        example = "anyconnect";
> +        type = types.str;

```suggestion
        type = types.enum [ "anyconnet" "array" ... ];
```
having the type list all its valid values instead of doing it in the description is usually preferrable
