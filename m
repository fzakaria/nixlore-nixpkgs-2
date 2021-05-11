From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix bubblewrap opengl-driver path
Date: Tue, 11 May 2021 06:40:41 +0000
Message-ID: <122333.c837929494@nixpkgs.nixlore.dev>
In-Reply-To: <122333@nixpkgs.nixlore.dev>
References: <122333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122333#issuecomment-837929494
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! Yeah, it's a really heavy build.

I wasn't able to reproduce it exactly, but I think I got reasonably close. My theory was that your `LD_LIBRARY_PATH` contains `/run/opengl-driver/lib`, likely because of `hardware.opengl.setLdLibraryPath`, and that's what's causing the issue. I tried setting it manually and `webkitgtk` programs hangs at start-up, but they don't immediately crash with an error message, like they seemed to do for you. If you can confirm the contents of `LD_LIBRARY_PATH`, that would help.

It does at least fix _an_ issue, if it doesn't fix yours, we'll have to revisit it.
