From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 14:23:48 +0000
Message-ID: <162808.rc892451539@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889526744@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889526744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892451539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +        schleuder-cli list new security@${domain} alice@${domain} alice.asc
> +
> +        msmtp --auto-from security@${domain} --host=${domain} --port=25 --tls --tls-starttls <<EOF
> +        Subject: really big security issue!!
> +        From: person@${domain}
> +
> +        I found a big security problem!
> +        EOF

I would expect that to work, given that it is wrapped in EOF. I didn't test it.
