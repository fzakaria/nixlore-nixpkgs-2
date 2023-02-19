From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add ipset runtime dependency
Date: Sun, 19 Feb 2023 07:01:12 +0000
Message-ID: <176520.c1435910180@nixpkgs.nixlore.dev>
In-Reply-To: <176520@nixpkgs.nixlore.dev>
References: <176520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176520#issuecomment-1435910180
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for doing such a bad job shepherding this PR!

I'm fairly confident we still want this, and that ipset does work. If anyone runs into issues in practice, we can figure em out then.

I've rebased this and verified tests still pass:

```
$ nix build '.#nixosTests.k3s.single-node.k3s_1_26'
$ nix build '.#nixosTests.k3s.single-node.k3s_1_25'
$ nix build '.#nixosTests.k3s.single-node.k3s_1_24'
# I skipped 1_23 since these run a bit slow on my current internet, and it'll vanish soon anyway!
```

I think this should be good to go again; sorry again for being slow here!
