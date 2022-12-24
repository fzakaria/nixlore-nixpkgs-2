From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/macos-builder: review comments from #206951
Date: Sat, 24 Dec 2022 02:15:21 +0000
Message-ID: <207486.rc1056715141@nixpkgs.nixlore.dev>
In-Reply-To: <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
References: <207486@nixpkgs.nixlore.dev> <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207486#discussion_r1056715141
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -62,11 +65,11 @@ in
> [...]
> -        INSTALL=${hostPkgs.coreutils}/bin/install
> -        "''${INSTALL}" -g nixbld -m 600 "''${KEYS}/${user}_${keyType}" ${privateKey}
> -        "''${INSTALL}" -g nixbld -m 644 "''${KEYS}/${user}_${keyType}.pub" ${publicKey}
> +      installCredentials = let
> +        install = hostPkgs.coreutils}/bin/install;
> +      in pkgs.writeShellScript "install-credentials" ''
> +        "${install}" -g nixbld -m 600 "''${1}/${user}_${keyType}" ${privateKey}
> +        "${install}" -g nixbld -m 644 "''${1}/${user}_${keyType}.pub" ${publicKey}

I don't feel like this improves the readability of the Nix code, but at the expense of the readability of the generated script

I think whether or not the `install` should be inlined is debatable, but definitely the change to inline `KEYS` feels like a clear regression for readability
