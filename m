From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: update all packages
Date: Tue, 19 Apr 2022 16:12:29 +0000
Message-ID: <167375.c1102837292@nixpkgs.nixlore.dev>
In-Reply-To: <167375@nixpkgs.nixlore.dev>
References: <167375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167375#issuecomment-1102837292
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this might have broken evaluation of the asterisk module in certain configs, because it does a bunch of IFD and tries to read a file (`/nix/store/[…]-asterisk-19.3.1/etc/asterisk/cdr_syslog.conf`), which doesn't exist anymore.

Maybe that module should be refactored to
1. not do all that IFD anymore
2. fix this
