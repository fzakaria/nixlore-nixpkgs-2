From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Thu, 27 Apr 2023 12:09:55 +0000
Message-ID: <227916.rc1179055525@nixpkgs.nixlore.dev>
In-Reply-To: <227916.patch.5eb2e64d80c6@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.patch.5eb2e64d80c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1179055525
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    repo = "lldap";
> +    rev = "v${version}";
> +    hash = "sha256-FAUTykFh2eGVpx6LrCjV9xWbBPH8pCgAJv3vOXFMFZ4=";
> +  };
> +
> +  # `Cargo.lock` has git dependencies, meaning can't use `cargoHash`
> +  cargoLock = {
> +    # 0.4.3 has been tagged before the actual Cargo.lock bump, resulting in an inconsitent lock file.

Did you raise this issue upstream already? This seems like it wouldn't affect only us?
