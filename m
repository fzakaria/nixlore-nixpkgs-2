From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Thu, 06 May 2021 00:50:36 +0000
Message-ID: <121247.c833146417@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#issuecomment-833146417
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that while the default confdir is `/etc/reader.conf.d` if not specified, when we're building it with the nix, that gets set to `$out/etc/reader.conf.d`.

So the *real* fix would be to change it to that instead. Thanks for your patience @thblt - do you mind revising this PR?
