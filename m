From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 02 Nov 2022 16:17:28 +0000
Message-ID: <195359.c1300808448@nixpkgs.nixlore.dev>
In-Reply-To: <195359@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#issuecomment-1300808448
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I just notice that the `$out/bin/thisroot.sh` in current version of `root` in Nixpkgs doesn't contain commands like `ps` and `lsof`, which is why it doesn't break the dependent packages so far. The dependent packages get broken once overriding `root.src` with the upstream master branch source.

There's still a need to patch `thisroot.sh` for the current version to allow it to be sourced in a bare-minimum environment and make the behavior more deterministic.

The two commands are introduced since https://github.com/root-project/root/pull/10332 . Maybe I should remove `procps` and `lsof` from the dependency list of the current expression of `root` package.
