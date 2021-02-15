From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 16:04:41 +0000
Message-ID: <112322.rc576293389@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576293389
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,68 @@
> [...]
> +in
> +{
> +  options = {
> +    services.step-ca = {
> +      enable = lib.mkEnableOption "the smallstep certificate authority server";
> +      settings = lib.mkOption {
> +        type = lib.types.anything;
> +        description = "See https://smallstep.com/docs/step-ca/configuration. https://smallstep.com/docs/step-cli/basic-crypto-operations#run-an-offline-x509-certificate-authority may also be useful. The easiest way is probably to use the existing smallstep tools to set up the CA and then import the config using e.g. `builtins.fromJSON`";

The [docbook](https://docbook.org) markup should be used for documenting NixOS modules.
```suggestion
        description = ''
          Settings that goes into <filename>ca.json</filename>. See
          <link xlink:href="https://smallstep.com/docs/step-ca/configuration">
          the step-ca manual</link> for more information. The easiest way to
          configure this module would be to run <literal>step ca init</literal>
          to generate <filename>ca.json</filename> and then import it using
          <literal>builtins.fromJSON</literal>.
          <link xlink:href="https://smallstep.com/docs/step-cli/basic-crypto-operations#run-an-offline-x509-certificate-authority">This article</link>
          may also be useful if you want to customize certain aspects of
          certificate generation for your CA.
        '';
```
