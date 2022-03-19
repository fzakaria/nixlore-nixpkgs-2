From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/galene: systemd unit hardening
Date: Sat, 19 Mar 2022 10:26:38 +0000
Message-ID: <156163.c1072984597@nixpkgs.nixlore.dev>
In-Reply-To: <156163@nixpkgs.nixlore.dev>
References: <156163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156163#issuecomment-1072984597
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For comparison purposes, OpenSUSE is shipping most of these hardening options : https://build.opensuse.org/package/view_file/openSUSE:Factory/galene/galene.service

Some differences:
```diff
-RestrictAddressFamilies= AF_INET AF_INET6 AF_UNIX
+RestrictAddressFamilies= AF_INET AF_INET6
-SystemCallFilter=~ @clock @cpu-emulation @debug @keyring @module @mount @raw-io @reboot @swap @obsolete @timer @resources @privileged @pkey @obsolete @setuid OpenSUSE
+SystemCallFilter= @system-service ~@privileged ~@resources
```

I don't see why Galène would need `AF_UNIX`.
