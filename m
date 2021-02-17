From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Wed, 17 Feb 2021 11:53:33 +0000
Message-ID: <112322.rc577549901@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577549901
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +          configure this module would be to run <literal>step ca init</literal>
> +          to generate <filename>ca.json</filename> and then import it using
> +          <literal>builtins.fromJSON</literal>.
> +          <link xlink:href="https://smallstep.com/docs/step-cli/basic-crypto-operations#run-an-offline-x509-certificate-authority">This article</link>
> +          may also be useful if you want to customize certain aspects of
> +          certificate generation for your CA.
> +          You need to change the database storage path to <filename>/var/lib/step-ca/db</filename>.
> +          The <option>services.step-ca.settings.address</option> option will be ignored and overwritten by <option>services.step-ca.address</option> and <option>services.step-ca.port</option>.

This should be placed inside a warning tag because it describes behavior that is likely to surprise first-time users of this module. This way, the docs would render it more prominently. Here's an example of how it looks like for [users.mutableUsers](https://nixos.org/manual/nixos/stable/options.html#opt-users.mutableUsers):
https://user-images.githubusercontent.com/7343721/108200322-a8a3b700-7161-11eb-8a7a-12bb6b6c7101.png
```suggestion

          <warning>
            <para>
              The <option>services.step-ca.settings.address</option> option
              will be ignored and overwritten by
              <option>services.step-ca.address</option> and
              <option>services.step-ca.port</option>.
            </para>
          </warning>
```
