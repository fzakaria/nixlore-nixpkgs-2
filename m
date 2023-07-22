From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 22 Jul 2023 13:31:25 +0000
Message-ID: <237838.r1542093817@nixpkgs.nixlore.dev>
In-Reply-To: <237838@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#pullrequestreview-1542093817
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In a way this proposal isn't ambitious enough. It relies too much on the user to specify the old state, which I think is a no go. The configuration should be the end state, not a step in a process.

While I would love to encourage any progress on migrations, going down this path leads to a local optimum that makes the properly declarative solution harder to achieve in the future.

I suppose you could still keep the option to specify the old package, but it should be optional. By default, the script should derive it from the file system state.

Until the old package and old location options are removed or optional "overrides", I would urge not to merge this.
