From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 05:06:59 +0000
Message-ID: <208766.c1369399961@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1369399961
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right. For user root I did set now the and rebuild `initalHashedPassword = "$......";` --> password was set for root.
I did then set `ìnitialHashedPassword = null; hashedPassword = "$..."` --> password was set for root.

After that, I removed the `mutableUser = false;` line and again set `ìnitialHashedPassword = null; hashedPassword = "$..."` --> password was set for root.

The problem really seems to be the `initialHashedPassword`. And it's confusing why it behaves different for root user and other users.
