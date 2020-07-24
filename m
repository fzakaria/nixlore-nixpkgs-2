From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:44:54 +0000
Message-ID: <93659.rc459877983@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859388@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459877983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,253 @@
> [...]
> +          #
> +          # An other way would be to remove /run/user/0 with:
> +          # BindPaths = ["/var/empty:/run/user"];
> +          # but this would also require a more complex passphrase uploading:
> +          # ssh root@example.org "unshare --mount sh -c '
> +          #   mount --bind /var/empty /run/user;
> +          #   gpg-preset-passphrase --homedir /var/lib/gnupg --preset $keygrip'"
> +          ExecStartPre = "${pkgs.coreutils}/bin/install -D -d -m 640 /run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts";

Because of gpg-daemon I tried to avoid all gpg shenanigans in `sops-nix`. In the future sops will also support age and hence can even avoid gnupg on the user side.
