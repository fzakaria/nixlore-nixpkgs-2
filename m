From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.23 -> 3.2.5
Date: Mon, 23 Oct 2023 16:58:27 +0000
Message-ID: <207172.rc1368986779@nixpkgs.nixlore.dev>
In-Reply-To: <207172.rc1333698139@nixpkgs.nixlore.dev>
References: <207172@nixpkgs.nixlore.dev> <207172.rc1333698139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207172#discussion_r1368986779
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/at/default.nix b/pkgs/tools/system/at/default.nix
> @@ -5,22 +5,38 @@
> [...]
> +      --replace '$(INSTALL) -d -o root -g root' '$(INSTALL) -d' \
> +      --replace '$(INSTALL) -g root -o root' '$(INSTALL)' \
> +      --replace '$(INSTALL) -g $(DAEMON_GROUPNAME) -o $(DAEMON_USERNAME)' '$(INSTALL)' \
> +      --replace '$(INSTALL) -o root -g $(DAEMON_GROUPNAME)' '$(INSTALL)' \
> +      --replace '$(DESTDIR)$(etcdir)' "$out/etc" \
> +      --replace '$(DESTDIR)$(ATJOB_DIR)' "$out/var/spool/atjobs" \
> +      --replace '$(DESTDIR)$(ATSPOOL_DIR)' "$out/var/spool/atspool" \
> +      --replace '$(DESTDIR)$(LFILE)' "$out/var/spool/atjobs/.SEQ" \

I don't understand why do you want me to do that?

These variables are already set during the configure phase if I'm not mistaken: https://salsa.debian.org/debian/at/-/blob/upstream/3.2.5/configure.ac#L170.
