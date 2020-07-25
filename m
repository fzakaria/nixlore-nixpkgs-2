From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Sat, 25 Jul 2020 00:34:37 +0000
Message-ID: <93659.rc460340540@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859773@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r460340540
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

Good news! In fact `pam_systemd` uses a unit to setup `/run/user/0` and an `ExecStartPost=` running the `install` hack can be added to the instance of the template used, by writing to `/etc/systemd/system/user-runtime-dir@0.service.d/override.conf` (which requires another hack in NixOS, but is doable). Also, because `ExecStartPost=` is taken into account for the purpose of `Before=`/`After=` ordering constraints, this prevents race condition regarding the uploading commands. And for the decrypting services I've kept the `BindReadOnlyPaths=` hack.
