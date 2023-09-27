From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 21:47:40 +0000
Message-ID: <257692.rc1339256956@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339256956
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

Would be great if someone would split the built-in server:
https://docs.ankiweb.net/sync-server.html#with-cargo

That should generate a much smaller package (without qt etc dependencies)

Doesn't have to be done in this PR, but that was one of the reasons I didn't do this back when I added anki-sync-server-rs (the standalone server didn't exist at the time)
