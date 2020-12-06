From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:38:51 +0000
Message-ID: <106073.rc537063584@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537063584
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -1,13 +1,154 @@
> [...]
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Public key of the host in PEM format.
> +
> +          This will be appended as-is in the host's configuration file.
> +        '';
> +      };

```suggestion
      rsaPublicKey = mkOption {
        type = types.str;
        default = "";
        description = ''
          Legacy RSA public key of the host in PEM format, including start and end markers.
          This will be appended as-is in the host's configuration file.
          
          The ed25519 public key can be specified using the <option>settings.Ed25519PublicKey</option> option instead.
        '';
      };
```
