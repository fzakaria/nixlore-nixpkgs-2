From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:31:56 +0000
Message-ID: <165883.rc835916280@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835911066@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835911066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835916280
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +      privateKey = mkOption {
> +        description = ''
> +          Private key to authenticate with. Either a file name or
> +          a PKCS#11 URL.
> +        '';
> +        example = "/var/lib/secrets/openconnect_private_key.pem";
> +        default = null;
> +        type = types.nullOr types.str;

it would insofar that the option docs state "path or string" as the type of the option, and it'd allow derivations without a bunch of wrapping (which could be beneficial for testing). ideally we'd want to have a `either path pkcs11` of sorts, but we don't know enough about pkcs11 to make a proper suggestion :/

(maybe with `pkcs11 = strMatching "pkcs11:.+" // { name = "PKCS#11 URI"; }`? it needn't do a complete validity check, just enough to catch most mistakes)
