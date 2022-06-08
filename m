From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 12:58:51 +0000
Message-ID: <162808.rc892329956@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889526796@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889526796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892329956
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +        #!${pkgs.runtimeShell}
> +        set -exuo pipefail
> +
> +        sudo -u alice gpg --passphrase-fd 0 --batch --yes --quick-generate-key 'alice@${domain}' rsa4096 sign,encr < <(echo)
> +        sudo -u alice gpg --armor --export alice@${domain} > alice.asc
> +        schleuder-cli list new security@${domain} alice@${domain} alice.asc
> +
> +        msmtp --auto-from security@${domain} --host=${domain} --port=25 --tls --tls-starttls <<EOF

It deduces the envelope-from from the header-from, in this case "person@acme.test". It's fairly irrelevant, I'm just used to using msmtp with `--auto-from`, we can take this out if you like.
