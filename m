From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Sat, 20 Aug 2022 12:33:47 +0000
Message-ID: <184826.c1221306840@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1221306840
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having neither /bin nor /usr/bin would definitely have an appeal.

It needs further testing though:

While we should be able to match on /bin/sh and /usr/bin/env, we probably would need to take care of parsing the rest of the line, to handle command arguments, no?

Can we guarantee the binfmt registrations happen early enough, before any scripts with shebangs are executed?
