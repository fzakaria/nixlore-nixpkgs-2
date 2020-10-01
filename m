From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Remove references from emacs.pdmp
Date: Thu, 01 Oct 2020 07:56:58 +0000
Message-ID: <99239.c701961059@nixpkgs.nixlore.dev>
In-Reply-To: <99239@nixpkgs.nixlore.dev>
References: <99239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99239#issuecomment-701961059
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Emacs is still about 85 MiB larger than in NixOS 20.03. For a large part this is because the closure now contains two (!) copies of systemd, where previously it only depended on `systemd.lib`.

Edit: I created issue #99240 for that. We could just drop the systemd dependency in Emacs (looking at the source, it only affects running Emacs in daemon mode as a systemd unit, which I doubt anybody really cares about). However that wouldn't help since Emacs also depends on dbus, which in turn depends on systemd.
