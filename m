From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 05 Aug 2020 18:06:33 +0000
Message-ID: <93659.rc465909525@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r465909525
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,271 @@
> [...]
> +        description = "Install secret ${secret.path}";
> +        after = ["gpg-agent.service"];
> +        wants = ["gpg-agent.service"];
> +        script = ''
> +          set -o pipefail
> +          set -eux
> +          decrypt() {
> +            ${pkgs.gnupg}/bin/gpg --homedir '${gnupgHome}' --no-autostart --batch --decrypt '${secret.gpg}' |

Is there a newline escape missing here?
