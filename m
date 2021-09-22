From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 17:01:39 +0000
Message-ID: <138178.c925113542@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925113542
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be pedantic the entire interface is completely ABI stable

I think the issue is that a module like `libnss_mymachine` causes libraries from another glibc to be loaded into the same process. It may be possible to fix this (maybe by removing glibc from the `RUNPATH` of those modules so that it will have to use the glibc from the executable).

> But there are tons of problems at the moment.

Maybe but I think the ABI problems caused by having a global NSS directory will be bigger. See the experiences with incompatible OpenGL libraries and locale_archives.

Some of our nscd problems might be fixed by switching to unscd.
