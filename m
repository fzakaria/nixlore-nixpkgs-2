From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Tue, 25 Jan 2022 14:56:32 +0000
Message-ID: <154938.c1021268740@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1021268740
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [linked issue](https://lists.gnu.org/archive/html/bug-gnulib/2009-02/msg00106.html), it is running this test to perform feature detection. As far as I can tell the segfault means the test failed. The linked issue doesn't even suggest that making it stop segfaulting is a valid goal, but that the issue is in how glibc handles and displays the segfault.

I don't think there is anything we can do here, since we're not going to disable `fortify` hardening. Probably the right next step if you wanted to dig in to this is to engage further with the gnulib and glibc communities, and try to find an alternative way to perform the detection.

I'm going to close the issue since it isn't really an issue with Nix / Nixpkgs, and apparently upstream doesn't think it is an issue either.
