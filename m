From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Sun, 10 Sep 2023 14:14:23 +0000
Message-ID: <253879.c1712825924@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1712825924
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof actually the "funkiness" is our `npm pack` parsing with `jq` balking at the scripts being run at all and being output to stdout prior to the actual JSON output

I'm surprised that hasn't come up until now, but I'll have to see if I can fix that in our install hook...
