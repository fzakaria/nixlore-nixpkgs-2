From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 12:44:26 +0000
Message-ID: <93659.rc460029047@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459859773@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459859773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r460029047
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

Oh, ok, `InaccessiblePaths=/run/user/0` doesn't work either if `/run/user/0` does not exist. And `InaccessiblePaths=-/run/user/0` (note the `-`) doesn't mount anything if `/run/user/0` does not exist. So AFAICS that could only be `InaccessiblePaths=/run/user` or `BindReadOnlyPaths=/var/empty:/run/user/0/gnupg`
