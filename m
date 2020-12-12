From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: conditionally provision required directories with StateDirectory
Date: Sat, 12 Dec 2020 08:18:02 +0000
Message-ID: <106697.c743722523@nixpkgs.nixlore.dev>
In-Reply-To: <106697@nixpkgs.nixlore.dev>
References: <106697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106697#issuecomment-743722523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I think I got convinced that `StateDirectory` is better for the simple cases of NixOS' modules. Quoting `systemd.exec(1)`:

> tmpfiles.d(5) provides functionality that overlaps with these options. Using these options is recommended, because the lifetime of the directories is tied directly to the lifetime of the unit, and it is not necessary to ensure that the tmpfiles.d configuration is executed before the unit is started.

And I also think it won't affect existing users that do nothing besides using the defaults. It didn't even affect me which I was using tmpfiles rules on these directories.
