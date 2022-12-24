From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Sat, 24 Dec 2022 09:42:08 +0000
Message-ID: <206284.c1364499414@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1364499414
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plead temporary insanity, perhaps lack of sleep—half of my points above are bogus. The build system is already smarter than I give it credit for, and among other things a copy of the *prebuilt* manual is already bundeld in the source package. By default if developer mode (`--enable-developer`) is not enabled the manual will not be rebuilt, fonts won't be downloaded, etc. It will just install the PDF that shipped with the sources.

Whatever the original problem was above, the `bsdtar` check I suppose, is actually a small bug because we don't need it even for `--with-manual` as long as developer mode isn't enabled. I'll try to fix this PR up, but also a v0.14.7 that addresses this upstream is in the works.
