From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 20:28:24 +0000
Message-ID: <243169.rc1420999121@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420864129@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420864129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420999121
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

I'll leave another update about this part a bit later. I found a neat executable in heimdal called `verify_krb5_conf` that might make for a good checkphase, similar to the one that checks nginx config if you're familiar with it.
