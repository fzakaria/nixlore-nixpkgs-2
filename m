From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 13:52:46 +0000
Message-ID: <165883.rc835911098@nixpkgs.nixlore.dev>
In-Reply-To: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835911098
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +      certificate = mkOption {
> +        description = ''
> +          Certificate to authenticate with. Either a file name or
> +          a PKCS#11 URL.
> +        '';
> +        default = null;
> +        example = "/var/lib/secrets/openconnect_certificate.pem";
> +        type = types.nullOr types.str;

```suggestion
        type = types.nullOr types.path;
```
