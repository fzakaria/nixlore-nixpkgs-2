From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 22 Jul 2020 20:39:26 +0000
Message-ID: <93659.rc459069086@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459069086
X-GitHub-Login: Mic92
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

What do you think about installing it to `/run/keys` by default. In sops-nix I do this and create symlinks from there. This way secrets are kept in RAM. Combined with hardware security tokens for GPG no secret would be persistently stored.
