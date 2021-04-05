From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 19:21:07 +0000
Message-ID: <118479.c813591116@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813591116
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package keeps runtime reference to foo.dev, I'd typically consider it a mistake, though in some cases it may be hard to fix (/cc #118410).

It's indeed a mistake, albeit a regular one: see #98755 for another recent case.  You also need to dev output to compile C programs that use mesa as a dependency.  It's nice if you don't have to download (unused) mesa drivers and a (second) copy of LLVM for that.

> I can set it up myself when you think it's a good moment.

I'm not sure if we should also move the headers to the driversdev output (instead of just the pkg-config file).  Aside from that, I'd say this is PR is ready.
