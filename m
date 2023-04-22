From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql80
Date: Sat, 22 Apr 2023 19:00:09 +0000
Message-ID: <226673.c1518733210@nixpkgs.nixlore.dev>
In-Reply-To: <226673@nixpkgs.nixlore.dev>
References: <226673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226673#issuecomment-1518733210
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, fdd49f1bcd8 from that PR is the last good commit, then there's a series of commits that fail with undefined variables, then 5f57c2e0f97 is where the build gets far enough to encounter this error.

I guess I'll add this to the project they created for follow-ups to that PR.

I'm pretty out of my depth here in terms of ideas for a fix.  I found https://bugs.mysql.com/bug.php?id=61297 which mentions running `make abi_update` to fix a similar issue a couple years back, but I'm not sure if that makes sense in nixpkgs or not.
