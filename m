From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:45:28 +0000
Message-ID: <162808.rc889526627@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889526627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +      pkgs.msmtp
> +      (pkgs.writeScriptBin "do-test" ''
> +        #!${pkgs.runtimeShell}
> +        set -exuo pipefail
> +
> +        sudo -u alice gpg --passphrase-fd 0 --batch --yes --quick-generate-key 'alice@${domain}' rsa4096 sign,encr < <(echo)
> +        sudo -u alice gpg --armor --export alice@${domain} > alice.asc
> +        schleuder-cli list new security@${domain} alice@${domain} alice.asc

```suggestion
        # Generate a GPG key and a new schleuder list owned by that GPG key
        sudo -u alice gpg --passphrase-fd 0 --batch --yes --quick-generate-key 'alice@${domain}' rsa4096 sign,encr < <(echo)
        sudo -u alice gpg --armor --export alice@${domain} > alice.asc
        schleuder-cli list new security@${domain} alice@${domain} alice.asc
```
Guessing comments to clarify my understanding of what happens here.
