From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:22:53 +0000
Message-ID: <93659.rc459871479@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859388@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459871479
X-GitHub-Login: ju1m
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

Hmm, indeed it may, even if this `ExecStartPre=` is here only for the `gpg`/`gpg-preset-passphrase` calls to upload material, not for the `gpg-agent` (using `systemd.sockets.gpg-agent`) itself, nor for the `secret-*.service` (which redo the same in their loop) if no `secret-*.service` remain in the `activating` state, the `/run/user/0` could disappear for good if root logins/logouts, at this state it's ok because no `/run/user/0` also redirects to the right socket but when login again to upload the OpenPGP material, there would be a `/run/user/0` but no `/run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts` and the connection to the right `gpg-agent ` would fail.
The obvious solution I see to this is to require to run `install -D -d -m 640 /run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts` in the upload command before calling `gpg`/`gpg-preset-passphrase`, it would be equivalent to setting a custom `GPG_AGENT_INFO` on old `gpg`.
Concerning the "user-configured gpg-daemon" you would not recommend, well, if you don't recommend it I'll stay with requiring this `install` on upload :\
