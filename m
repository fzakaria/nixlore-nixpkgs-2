From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 04:35:38 +0000
Message-ID: <93659.rc459847752@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459069086@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459069086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459847752
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pass.nix b/nixos/modules/security/pass.nix
> @@ -0,0 +1,200 @@
> [...]
> +          decrypt() {
> +            {
> +            ${pkgs.gnupg}/bin/gpg --batch --pinentry-mode loopback \
> +             --passphrase-file '${secret.passphraseFile}' \
> +             --decrypt '${secret.gpg}' \
> +            ${lib.optionalString (secret.pipe != null) (" | "+secret.pipe)}
> +            } |
> +            install -D -m '${secret.mode}' -o '${secret.user}' -g '${secret.group}' /dev/stdin \

By default secrets are already installed in `/run`, and now the passphrase no longer comes from a file but only from `gpg-agent`. This passphrase can be uploaded each time with `gpg-preset-passphrase`, or made persistent in a file loaded with `gpg-preset-passphrase` in the `postStart` of `gpg-agent.service`.
