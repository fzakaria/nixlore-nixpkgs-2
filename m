From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 22 Jul 2020 20:41:29 +0000
Message-ID: <93659.rc459070261@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459070261
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pass.nix b/nixos/modules/security/pass.nix
> @@ -0,0 +1,200 @@
> [...]
> +      lib.nameValuePair (lib.removeSuffix ".service" secret.service) {
> +        description = "Install secret ${secret.path}";
> +        script = ''
> +          set -o pipefail
> +          set -eux
> +          decrypt() {
> +            {
> +            ${pkgs.gnupg}/bin/gpg --batch --pinentry-mode loopback \

Does this not create a gpg daemon? Should be stopped afterwards or do we do not bother? Or does systemd kills it when the service finishes?
