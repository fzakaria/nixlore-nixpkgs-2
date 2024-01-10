From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 10 Jan 2024 19:25:56 +0000
Message-ID: <243169.rc1447854117@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1446659631@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1446659631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1447854117
X-GitHub-Login: h7x4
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

I don't think this would be correct. While these names happen to equal the ones listed in the submodule, there is no implication that the parts declared in the submodule are supposed to be removed from the general sections. If we are ever to declare another section for some kind of use in the future, it would have to be reverted.
