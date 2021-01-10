From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 23:40:02 +0000
Message-ID: <108923.c757564439@nixpkgs.nixlore.dev>
In-Reply-To: <108923@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#issuecomment-757564439
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could not get logs for some of the failures. Let me run it again.

OK, so for python37 failures I think I know the reason: when tried locally, it failed on missing "typing-extensions" dependency during the build. "typing-extensions" seems to be built-in starting from python38 so I haven't noticed it during my testing, as all the previous tests I've done were with python38. I've added an explicit dependency to "typing-extensions" and updated the PR, please try it again.

The failures with python38, OTOH, are surprising as I've built locally both cuda and non-cuda versions successfully, so getting the error logs from these would be very useful indeed!
