From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:39:34 +0000
Message-ID: <93659.rc459876227@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859388@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459876227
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

I think your install command can fail in the following case:

1. No tmpfs exists at /run/user/0, your service runs: `install -D -d -m 640 /run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts`
2. A root user logins in and `/run/user/0` is mounted

I will probably still works because gpg starts a new daemon but now you have two gpg-daemons.
So the question is why not just set TMPDIR to /tmp and use PrivateTmp=true? Than gpg should use this directory but the daemon is private to your service and its socket not accessible to the outside.
