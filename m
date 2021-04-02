From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Fri, 02 Apr 2021 20:05:51 +0000
Message-ID: <118340.r627239146@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#pullrequestreview-627239146
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure the ability to compile custom keyboards is a hard blocker for this PR, since it's relatively straightforward to change `src` to your qmk fork in a NUR overlay [1], and easier to maintain if the base `qmk` itself is in the nixpkgs tree for overriding.  

Of course if you can think of a more simple/efficient/clear way to do this that's even better.

[1] Something like
```nix
qmk = super.qmk.overrideAttrs(_: { src = /home/bhipple/src/qmk_cli; });
```
or a deterministic `fetchFromGitHub` on your qmk fork if you'd like something more stable.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
