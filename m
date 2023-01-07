From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 13:19:25 +0000
Message-ID: <209192.rc1064003393@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063704824@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063704824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064003393
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/fix-makefiles.patch b/pkgs/servers/monitoring/cockpit/fix-makefiles.patch
> @@ -0,0 +1,34 @@
> [...]
> + 
> + # Automake: 'Variables using ... ‘sysconf’ ... are installed by install-exec.'
> + install-exec-hook::
> +-	mkdir -p $(DESTDIR)$(sysconfdir)/motd.d
> +-	ln -sTfr $(DESTDIR)/run/cockpit/motd $(DESTDIR)$(sysconfdir)/motd.d/cockpit
> +-	mkdir -p $(DESTDIR)$(sysconfdir)/issue.d
> +-	ln -sTfr $(DESTDIR)/run/cockpit/motd $(DESTDIR)$(sysconfdir)/issue.d/cockpit.issue
> ++	mkdir -p $(DESTDIR)$(prefix)$(sysconfdir)/motd.d

the default sysconf has PREFIX

i had to change sysconf because without it cockpit will not read from /etc but $out/etc instead
