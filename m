From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 13 Dec 2023 06:55:53 +0000
Message-ID: <243169.rc1424921116@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420864129@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420864129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1424921116
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    formatAtom = name: atom: let
> +      v = if isBool atom then boolToString atom else toString atom;
> +    in "${name} = ${v}";
> +  in
> +    name: value: pkgs.writeText name ''
> +      ${formatToplevel value}
> +    '';

Update: I played a bit around with `verify_krb5_conf`, but unfortunately it way too strict to be reasonable for a checkPhase. It also tries to resolve the domain names of `kdc` and `admin_server`, which is a no go in the sandboxed environment. Let's drop the idea and go with what we have.
