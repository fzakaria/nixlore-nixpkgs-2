From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 15:25:35 +0000
Message-ID: <165883.rc835923693@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835911066@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835911066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835923693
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

Cool! I didn't know that the type system was so flexible. I've pushed a new commit that uses the rudimentary pattern you suggested. (According to https://datatracker.ietf.org/doc/html/rfc7512#page-4 this should match against all valid PKCS#11 URIs.)
