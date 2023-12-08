From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 21:50:50 +0000
Message-ID: <243169.rc1421054136@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420864129@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420864129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421054136
X-GitHub-Login: dblsaiko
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

No, I actually changed this part, your code originally had what you're suggesting here. I changed it so that the file has a final newline.
