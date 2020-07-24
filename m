From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 05:34:07 +0000
Message-ID: <93659.rc459859388@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459859388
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

I think there might be a problem here: `/run/user/0` is a `tmpfs`. So its not just about deleting files but the whole filesystem is remounted. As a result this might lead to race conditions where a root user logins or out during deployment where the fs is mounted again.
If you really want to depend on an existing user-configured gpg-daemon (which I would not recommend because I don't see a sane way how this session can be assured to be present on boot) than the service should make its own login session. One way to do this would be a systemd user unit for root itself. The systemd user unit session could be started/stopped by this systemd service itself. It might be also possible to achieve the same using `systemd-run`.
