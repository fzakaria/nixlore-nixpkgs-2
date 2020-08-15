From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sat, 15 Aug 2020 21:30:25 +0000
Message-ID: <95222.c674449189@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674449189
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the files weren't created on my system. Kept getting CHDIR errors for (`/var/lib/knot-resolver`) and then errors about `/run/knot-resolver` not existing for the control.

It actually looks like I'm missing `/etc/tmpfiles.d/knot-resolver.conf`.

Seems like the problem is that the derivation being used has a symlink to the `lib/` directory and it doesn't end up propagating. Using the unwrapped derivation gives me the file in tmpfiles.d.
