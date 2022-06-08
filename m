From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:01:50 +0000
Message-ID: <162808.rc892333205@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889526982@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889526982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892333205
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +        msmtp --auto-from security@${domain} --host=${domain} --port=25 --tls --tls-starttls <<EOF
> +        Subject: really big security issue!!
> +        From: person@${domain}
> +
> +        I found a big security problem!
> +        EOF
> +        sleep 5
> +        mail=$(find /var/spool/mail -type f)

Yes. The email flows as follows:
```
msmtp
  ⬇️
postfix
  ⬇️
schleuder (resends it encrypted)
  ⬇️
postfix
  ⬇️
maildir
```
So really, we want to wait until it's in the maildir. I'll implement that more cleanly than with a sleep :)
