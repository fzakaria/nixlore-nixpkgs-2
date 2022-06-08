From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:03:05 +0000
Message-ID: <162808.rc892334781@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889527354@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889527354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892334781
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +        sleep 5
> +        mail=$(find /var/spool/mail -type f)
> +
> +        read list_key_fp address < <(schleuder-cli keys list security@${domain} | grep security@)
> +        schleuder-cli keys export security@${domain} $list_key_fp > list.asc
> +
> +        sudo -u alice gpg --import <list.asc
> +        sudo -u alice gpg -d $mail >&2

Yes, since gpg would exit nonzero if it couldn't be decrypted (in fact, even if it doesn't have the key to verify the signature). I'll add a check for the expected plaintext nonetheless.
