From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 14:58:15 +0000
Message-ID: <97702.c733027786@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733027786
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `tmpfiles` is that even the way lines in `tmpfiles.d` merge isn't super-well defined upstream.

Also, tmpfiles run "imperatively" once during system boot (`sysinit.target`), and every time a nixos config is activated. This doesn't account for things mounted at a later time, and the dependencies required to be satisfied before that.

`{State,Runtime,…}Directory=` however run immediately while starting up the service using it. They're constrained to certain paths, sure, but is that what rules them out? Can you give some examples of the things you can't do with them, but where `systemd.tmpfiles.rules` isn't sufficient, and you need the composability of what this PR introduced?
