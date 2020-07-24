From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 07:27:10 +0000
Message-ID: <93659.rc459892468@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859388@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459892468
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

`TMPDIR` does not work because `/run/user` is hardcoded in gpg https://github.com/gpg/gnupg/blob/0904b8ef348a52335c378bee6dc90a978885d66f/common/homedir.c 
If the `install` is run just before the uploading `gpg` it's improbable that a root login could race it by mounting `/run/user/0`. 
Also, maybe there is also a way to have this `install` run when root logins, by putting it in a `profile` or else.
Using `BindPaths=` would only work within the scope of the unit, and the uploading would have to use `unshare --mount sh -c 'mount --bind /$sometmpfs /run/user && gpg …'`, note that it would be `BindPaths = ["/$sometmpfs:/run/user"];` not `BindPaths = ["/$sometmpfs:/run/user/0"];` because `/run/user/0` must not exist for `gpg` to default to `${homedir}/S.gpg-agent`. Yes `gpg` is a pain on this point, or I'm trying to have a persistent gpg-daemon the wrong way and should indeed consider a user session, I don't know, anyway, I hope it goes smoother for you with `sops`.
