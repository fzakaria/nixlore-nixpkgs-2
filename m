From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 13:43:51 +0000
Message-ID: <112322.rc576831995@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576831995
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +        type = lib.types.submodule {
> +          freeformType = with lib.types; attrsOf anything;
> +
> +          options.address = lib.mkOption {
> +            type = lib.types.str;
> +            default = "127.0.0.1";
> +            example = "0.0.0.0";
> +            description = "The address (and port but see <literal>port</literal> option for more details) the certificate authority should listen at.";

Warn users about setting `services.step-ca.address` without `services.step-ca.ports`.
```suggestion
            description = ''
              The address the certificate authority should listen at.

              <warning>
                <para>
                  This option would be ignored when the option
                  <option>services.step-ca.port</option> is
                  <literal>null</literal>.
                </para>
              </warning>
            '';
```
