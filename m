From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 07:35:01 +0000
Message-ID: <257692.rc1402995471@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339256956@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1402995471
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

I think it's easier to deal with small PRs (that one, a PR to update anki to 23.10, then this) but either work for me; I wanted to try to get this in small bits before nixos 23.11 but I think we're a wee late now so either work for me :)

For this PR as of now, we can't take https://github.com/NixOS/nixpkgs/pull/257692/commits/d7ae7c637c487147f83019752864e0a29fa8bbe7 (update anki to 23.10beta6)  -- I didn't keep updating the old branch but we'll need it to be a stable version (request from anki maintainers in the other PR, but it totally makes sense); anki 23.10.1 got released since so we can go ahead and upgrade to that.
Do you want to give it a try or shall I?

As for which PR to merge, I really don't mind either way; if this is ready I'm happy to close the other one. Otherwise I'll post it to the discourse topic of PRs ready to be merged and it shouldn't take too long...
