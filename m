From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 21:59:34 +0000
Message-ID: <243169.rc1421059799@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420849716@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420849716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421059799
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -0,0 +1,87 @@
> [...]
> +    options = {
> +      include = mkOption {
> +        default = [ ];
> +        description = mdDoc ''
> +          Files to include in the Kerberos configuration.
> +        '';
> +        type = listOf path;
> +      };

I think the `coercedTo` is just a shorthand to avoid having to do any postprocessing in config, if you know the postprocessing is only going to be type coercion anyway, or if it greatly simplifies the config block. I don't think it's necessary for the freeform stuff, since we're already doing a bunch of other things in the generator. It might actually be more readable and clear the way it is.
