From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 04:30:45 +0000
Message-ID: <93659.rc459846956@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459070261@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459070261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459846956
X-GitHub-Login: ju1m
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

Oh! indeed... and this gpg-agent would be destroyed by `pam_systemd` removing `/run/user/0/` when the last `root` logouts. This has given me the idea to leverage `gpg-agent` to avoid writting the passphrase on disk (though it's still possible if one wants a persistent setup). For that I had to rewrite most of the module, and also decided to rename it `security.gnupg` which is a clearer name wrt. what it does now. It was a bit hard to find a clean way to bypass the wipe out of `pam_systemd` to preserve `gpg-agent` but I may have found one, as explained in the comments. Thanks for bringing this to my attention.
