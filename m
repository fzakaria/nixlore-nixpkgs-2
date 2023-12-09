From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Sat, 09 Dec 2023 00:22:40 +0000
Message-ID: <243169.rc1421134777@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420872566@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420872566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421134777
X-GitHub-Login: dblsaiko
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

The path type actually seems to disallow empty values already (`lib.types.path.check ""  == false`). I'll leave it like it is then.
