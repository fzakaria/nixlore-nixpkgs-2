From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 17:39:20 +0000
Message-ID: <208766.c1370049079@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370049079
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging into that @tejing1!

I feel like `initialHashedPassword` shouldn't overwrite `hashedPassword` if its already set in general, so I may make a PR to adjust that behavior (because I can't imagine a scenario where that wouldn't be a surprising behavior), and I'll see if I can add a test too

Not looking forward to touching Perl code though... (or testing it enough to ensure I didn't break something else in that spaghetti-logic...)
