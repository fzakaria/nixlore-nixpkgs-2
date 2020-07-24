From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:41:31 +0000
Message-ID: <93659.rc459877013@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859773@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459877013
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

This is here for the `gpg --decrypt` just after, in the case where the `install` in `ExecStartPre=` in `gpg-agent.service` has been wiped out by a root login/logout but root is logged in again so `/run/usr/0` is here again. The only race I see is between this install and the `gpg` right after, which seems highly improbable.
I thought it could also help for the uploading `gpg`/`gpg-preset-passphrase` commands but as you pointed out there was a problem, and now I require this `install` also before the uploading commands.
