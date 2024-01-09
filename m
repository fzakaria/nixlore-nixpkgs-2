From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Tue, 09 Jan 2024 21:58:43 +0000
Message-ID: <243169.rc1446659631@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1446659631
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    formatToplevel = args @ {
> +      include ? [ ],
> +      includedir ? [ ],
> +      module ? [ ],
> +      ...
> +    }: let
> +      sections = removeAttrs args [ "include" "includedir" "module" ];

```suggestion
      sections = removeAttrs args (lib.attrNames options);
```

May require a `rec` further up
