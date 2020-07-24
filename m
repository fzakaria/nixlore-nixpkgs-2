From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 11:09:03 +0000
Message-ID: <93659.rc459989451@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859773@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459989451
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,253 @@
> [...]
> +        after = ["gpg-agent.service"];
> +        wants = ["gpg-agent.service"];
> +        script = ''
> +          set -o pipefail
> +          set -eux
> +          decrypt() {
> +            # In case /run/user/0 has been cleaned up by pam_systemd
> +            install -D -m 640 -d /run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts

Hmm, strangely enough my comment about removing completely `/run/user/0` is wrong now, it can just be empty, but I could have sworn emptying `/run/user/0` was not enough in my tests 12h ago. *shrugs*
```
$ ssh root@localhost
# gpg -K
# file /run/user/0/gnupg/S.gpg-agent
/run/user/0/gnupg/S.gpg-agent: socket
```
Both `unshare` and `system-run` work fine.
```
# unshare --mount sh -c "mkdir -p /run/user/0/gnupg && mount --bind /var/empty /run/user/0/gnupg && gpgconf --homedir $PWD --list-dirs agent-socket"
/var/lib/gnupg/S.gpg-agent
```
```
# systemd-run -P -p BindPaths='/var/empty:/run/user/0/gnupg' gpgconf --homedir /var/lib/gnupg --list-dirs agent-socket
Running as unit: run-u4801.service
/var/lib/gnupg/S.gpg-agent
```
I'll change the `install` hack to that `BindPaths=` hack, making it `BindReadOnlyPaths=`, in the services and in the uploading through `systemd-run -P`.
