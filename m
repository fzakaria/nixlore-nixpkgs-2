From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:49:13 +0000
Message-ID: <162808.rc889526982@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889526982
X-GitHub-Login: mweinelt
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

```suggestion
        
        # Wait for the mail to arrive in the local mail queue
        sleep 5
        mail=$(find /var/spool/mail -type f)
```

Is this the mail that arrives at the postfix instance, before being relayed to schleuder?
