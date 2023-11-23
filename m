From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 10:47:52 +0000
Message-ID: <257692.rc1403209411@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339256956@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1403209411
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +    # export passwords in environment variables in plaintext.
> +    ${
> +      concatMapStringsSep
> +      "\n"
> +      (x: ''export SYNC_USER${toString x.i}=${strings.escapeShellArg x.user.username}:${strings.escapeShellArg x.user.password}'')
> +      usersWithIndexesNoFile
> +    }
> +    exec ${cfg.package}/bin/anki --syncserver

Haven't done anything for anki 23.10.1, but I just did 23.10beta6 -> 23.10.1 for anki-sync-server-rs's anki dependency as a last struggle without any trouble so I expect it'll be fine just updating hashes (src and cargo deps).
I'll let you update this and close the other PR
