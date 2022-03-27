From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 13:52:30 +0000
Message-ID: <165883.rc835911066@nixpkgs.nixlore.dev>
In-Reply-To: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835911066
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

```suggestion
        type = types.nullOr types.path;
```
the path type also allows strings as long as they begin with a `/`. if the module never interpolates the path without running it through `toString` first nothing will be copied into the store either (though the common pattern in nixos modules currently is to copy paths when given as path literals, not copying when they're strings)
