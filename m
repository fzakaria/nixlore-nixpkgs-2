From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:52:07 +0000
Message-ID: <162808.rc889527354@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889527354
X-GitHub-Login: mweinelt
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

```suggestion
        # Import the list key into alice trust store and decrypt the mail
        sudo -u alice gpg --import <list.asc
        sudo -u alice gpg -d $mail >&2
```
Do we test that the decryption actually succeeds here?
