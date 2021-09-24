From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove superfluous sha256:, convert hash = "sha256:..." to sha256 = "sha256:..."
Date: Fri, 24 Sep 2021 12:19:59 +0000
Message-ID: <139171.c926581233@nixpkgs.nixlore.dev>
In-Reply-To: <139171@nixpkgs.nixlore.dev>
References: <139171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139171#issuecomment-926581233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the point of removing these exactly?

That you don't need to tell people to strip those prefixes in review and they answer with somewhere in tree this is done.

> The output printed by Nix contains the sha256: prefix.

Which is stripped for >99% of the hashes in nixpkgs.

Also all tooling strips those prefixes away and it just makes it harder whenever you do anything treewide and you need to add some optional things into regexes because there are a handful of legacy corner cases in thousands of matches.

> This does not solve any problem and causes problems for people who actually want to get things done.

Having to argue with people over and over that they shouldn't do X or Y and they start to argue that somewhere in the code it is still done prevents actual work from being done.
