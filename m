From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:43:19 +0000
Message-ID: <93659.rc459877519@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859388@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459877519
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

Ok. That does not work either because `/run` will be always used.

```
$ gpgconf --list-dirs
sysconfdir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/etc/gnupg
bindir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/bin
libexecdir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/libexec
libdir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/lib/gnupg
datadir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/share/gnupg
localedir:/nix/store/mi3axf21gf7lg8bilzxy8088ny4xwavg-gnupg-2.2.20/share/locale
socketdir:/run/user/1000/gnupg
dirmngr-socket:/run/user/1000/gnupg/S.dirmngr
agent-ssh-socket:/run/user/1000/gnupg/S.gpg-agent.ssh
agent-extra-socket:/run/user/1000/gnupg/S.gpg-agent.extra
agent-browser-socket:/run/user/1000/gnupg/S.gpg-agent.browser
agent-socket:/run/user/1000/gnupg/S.gpg-agent
homedir:/home/joerg/.gnupg
```

I am now actually in favor of:

```nix
BindPaths = ["/$sometmpfs:/run/user/0"];
```

This seems a lot less hacky.
