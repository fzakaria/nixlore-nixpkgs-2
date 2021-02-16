From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 13:33:32 +0000
Message-ID: <112322.rc576825258@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576825258
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +            default = "127.0.0.1";
> +            example = "0.0.0.0";
> +            description = "The address (and port but see <literal>port</literal> option for more details) the certificate authority should listen at.";
> +          };
> +          options.port = lib.mkOption {
> +            type = with lib.types; nullOr port;
> +            default = null;
> +            description = "The port the certificate authority should listen on. If this is not null it will be appended to the address option and therefore this diverges from upstream configuration which doesn't have this option.";

This would make it clear which options would be affected.
```suggestion
            description = ''
              The port the certificate authority should listen on. If this is
              not <literal>null</literal> it will have precedence over the
              option <option>services.step-ca.settings.address</option>.
            '';
```
