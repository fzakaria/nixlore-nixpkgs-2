From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:25:46 +0000
Message-ID: <165883.rc835915475@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835911066@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835911066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835915475
X-GitHub-Login: cyclic-pentane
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

Would that make any practical difference though? If I understand it correctly, that would essentially mean "either a string that starts with `/`, or a string"
