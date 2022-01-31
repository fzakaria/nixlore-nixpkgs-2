From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Spotify and misc Electron apps under firejail
Date: Mon, 31 Jan 2022 17:25:13 +0000
Message-ID: <155900.c1026024169@nixpkgs.nixlore.dev>
In-Reply-To: <155900@nixpkgs.nixlore.dev>
References: <155900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155900#issuecomment-1026024169
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vs49688: That's a totally fair point.

And after poking around a bit; it looks like this might be a legit firejail bug.  Specifically; if `/etc/fonts` is a symlink to a directory, then the `/run/firejail/lib/fcopy` invocation doesn't resolve it to a directory before deciding whether to copy it or copy files from it.
