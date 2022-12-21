From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Wed, 21 Dec 2022 04:01:11 +0000
Message-ID: <206951.rc1053961454@nixpkgs.nixlore.dev>
In-Reply-To: <206951.rc1053868736@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.rc1053868736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053961454
X-GitHub-Login: Gabriella439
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

Yeah, I deliberately did not do it that way because I wanted the script to be easier to read.  In particular, I wanted the script to fit within 80 columns
