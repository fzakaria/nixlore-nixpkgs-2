From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.23 -> 3.2.5
Date: Thu, 21 Sep 2023 23:36:37 +0000
Message-ID: <207172.rc1333698139@nixpkgs.nixlore.dev>
In-Reply-To: <207172.patch.a12b4ec80eb6@nixpkgs.nixlore.dev>
References: <207172@nixpkgs.nixlore.dev> <207172.patch.a12b4ec80eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207172#discussion_r1333698139
X-GitHub-Login: pbsds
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

Is it possible to set the following vars, as e.g. environs?

* `DESTDIR` = `$out`
* `etcdir` =  `/etc`
* `ATJOB_DIR` = `/var/spool/atjobs`
* `ATSPOOL_DIR` = `/var/spool/atspool`
* `LFILE` = `/var/spool/atjobs/.SEQ`
