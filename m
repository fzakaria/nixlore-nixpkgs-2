From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Thu, 09 Jun 2022 08:59:05 +0000
Message-ID: <162808.rc893252905@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889526744@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889526744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r893252905
X-GitHub-Login: lheckemann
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

Bash doesn't strip the leading space, but somehow msmtp seems to be fine with it. Bash would strip leading tabs with `<<-EOF` but, well, tabs.
