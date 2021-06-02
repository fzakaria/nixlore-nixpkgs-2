From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 02 Jun 2021 10:56:53 +0000
Message-ID: <106465.rc643847903@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r643847903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    csdWrapper = mkOption {
> +      description = ''
> +        A script that will produce a Host Integrity Protection (HIP) report,
> +        as described at https://www.infradead.org/openconnect/hip.html
> +      '';
> +      default = null;
> +      example = "${pkgs.openconnect}/libexec/openconnect/hipreport.sh";

Makes manual output clearer for users, they should not hard-code a store path.

```suggestion
      example = literalExample "\${pkgs.openconnect}/libexec/openconnect/hipreport.sh";
```
