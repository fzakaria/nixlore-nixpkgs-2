From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit: 284 -> 287 + update script
Date: Fri, 17 Mar 2023 01:23:16 +0000
Message-ID: <221188.rc1139529546@nixpkgs.nixlore.dev>
In-Reply-To: <221188.rc1138581477@nixpkgs.nixlore.dev>
References: <221188@nixpkgs.nixlore.dev> <221188.rc1138581477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221188#discussion_r1139529546
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -88,20 +88,26 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace 'mkdir -p $(DESTDIR)$(sysconfdir)/motd.d' 'mkdir -p $(DESTDIR)$(prefix)$(sysconfdir)/motd.d' \
> +      --replace 'ln -sTfr $(DESTDIR)/run/cockpit/motd $(DESTDIR)$(sysconfdir)/motd.d/cockpit' 'ln -sTfr $(DESTDIR)$(prefix)/run/cockpit/motd $(DESTDIR)$(prefix)$(sysconfdir)/motd.d/cockpit'  \
> +      --replace 'mkdir -p $(DESTDIR)$(sysconfdir)/issue.d' 'mkdir -p $(DESTDIR)$(prefix)$(sysconfdir)/issue.d' \
> +      --replace 'ln -sTfr $(DESTDIR)/run/cockpit/motd $(DESTDIR)$(sysconfdir)/issue.d/cockpit.issue' 'ln -sTfr $(DESTDIR)$(prefix)/run/cockpit/motd $(DESTDIR)$(prefix)$(sysconfdir)/issue.d/cockpit.issue'
> +
> +    substituteInPlace src/ws/Makefile-ws.am \
> +      --replace 'mkdir -p $(DESTDIR)$(sysconfdir)/cockpit/ws-certs.d $(DESTDIR)$(sysconfdir)/cockpit/machines.d' 'mkdir -p $(DESTDIR)$(prefix)$(sysconfdir)/cockpit/ws-certs.d $(DESTDIR)$(prefix)$(sysconfdir)/cockpit/machines.d' \
> +      --replace 'chmod 755 $(DESTDIR)$(sysconfdir)/cockpit/ws-certs.d $(DESTDIR)$(sysconfdir)/cockpit/machines.d' 'chmod 755 $(DESTDIR)$(prefix)$(sysconfdir)/cockpit/ws-certs.d $(DESTDIR)$(prefix)$(sysconfdir)/cockpit/machines.d'

This broke their build

I tried another approach, just editing the relevant references. Tested in my daily driver and it's working.
