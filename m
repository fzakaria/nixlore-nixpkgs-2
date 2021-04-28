From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: Set TimeoutStopSec=10
Date: Wed, 28 Apr 2021 19:27:38 +0000
Message-ID: <121069.c828720235@nixpkgs.nixlore.dev>
In-Reply-To: <121069@nixpkgs.nixlore.dev>
References: <121069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121069#issuecomment-828720235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: They also set `SuccessExitStatus=143`, which is odd. They don't reference `143` or `0x8f` in their codebase. Digged a bit into why this is: Someone seems to have copy & pasted that from a systemd unit that relies on the JVM, which uses 143 to signal successful termination.
