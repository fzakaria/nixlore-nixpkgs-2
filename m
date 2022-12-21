From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Wed, 21 Dec 2022 00:26:25 +0000
Message-ID: <206951.rc1053868736@nixpkgs.nixlore.dev>
In-Reply-To: <206951.patch.edd1cbf5d4d3@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.patch.edd1cbf5d4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053868736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +      # This installCredentials script is written so that it's as easy as
> +      # possible for a user to audit before confirming the `sudo`
> +      installCredentials = pkgs.writeShellScript "install-credentials" ''
> +        KEYS="''${1}"
> +        INSTALL=${hostPkgs.coreutils}/bin/install
> +        "''${INSTALL}" -g nixbld -m 600 "''${KEYS}/${user}_${keyType}" ${privateKey}
> +        "''${INSTALL}" -g nixbld -m 644 "''${KEYS}/${user}_${keyType}.pub" ${publicKey}

```suggestion
      installCredentials = let
        install = ${hostPkgs.coreutils}/bin/install;
      in pkgs.writeShellScript "install-credentials" ''
        "${install}" -g nixbld -m 600 "''${1}/${user}_${keyType}" ${privateKey}
        "${install}" -g nixbld -m 644 "''${1}/${user}_${keyType}.pub" ${publicKey}
```
If the goal is to make the script as easy as possible then this is in the end as easy as it gets.
