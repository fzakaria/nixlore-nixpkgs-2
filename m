From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 18:22:38 +0000
Message-ID: <243169.rc1420872566@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420872566
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    formatToplevel = args @ {
> +      include ? [ ],
> +      includedir ? [ ],
> +      module ? [ ],
> +      ...
> +    }: let
> +      sections = removeAttrs args [ "include" "includedir" "module" ];

Ref earlier comment about the module example. I'm not sure which of these are best. On one hand, including an empty string is definitely an error on the users part, but filtering is a bit easier.

```suggestion
      sections = removeAttrs args [ "include" "includedir" "module" ];
      include = filter (x: x != "") include;
      # assert assertMsg (!(elem "" include)) "krb5.conf can not include an empty string";
      # ... Same for the rest
```
