From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 10:09:05 +0000
Message-ID: <257692.rc1403166267@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339256956@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1403166267
X-GitHub-Login: telotortium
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

If you have Anki 23.10.1 ready to merge in a separate branch, then you can do that first. Otherwise, I'll try to merge everything in this PR tomorrow.
