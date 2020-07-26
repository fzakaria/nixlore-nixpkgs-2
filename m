From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Sun, 26 Jul 2020 17:17:59 +0000
Message-ID: <93837.c664016034@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#issuecomment-664016034
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dev says " xcffib.ConnectionException: xcb connection errors because of socket, pipe and other stream errors." means the X server is crashing. I don't know why, but an intermediate workaround seems to be to use pytest-rerunfailures to rerun tests.
I don't know what the failure probability is, so I chose 5 retries arbitrarily.

Some bad statistics:
Assuming randomly distributed failures (which is probably wrong), if 20 out of 300 tests fail, we estimate a failure probability of 1/15.  5 runs of that should be low enough

Edit: It's notable that those are marked "ERROR" and actually failing tests are marked "FAILED".
