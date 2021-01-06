From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Wed, 06 Jan 2021 23:37:14 +0000
Message-ID: <103902.c755779949@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-755779949
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess in terms of states we want:

* sa-update rc=1 -> exit 0 (no update found, nothing to do; no benefit of plumbing through the 1 to systemd verbatim)
* sa-update rc=0 -> exit rc of sa-compile (which bash implicitly does for the last command in the script)
* any other sa-update rc gets passed through literally as an error

And then we remove `SuccessExitStatus` and we should be good. Or so I hope. I'll try to cook something along these lines up tomorrow.
