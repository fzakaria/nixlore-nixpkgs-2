From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 26 Jan 2021 22:10:27 +0000
Message-ID: <100655.c767860563@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767860563
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Processes inside the soldier container don't want to read /etc/ld.so.cache and see NixOS' libraries

They shouldn't, unless you also bind mount `/etc/ld.so.cache`.

> They want to read whatever ld.so.cache filename is "naturally" loaded by glibc, and see soldier's libraries, read from the container's /etc/ld.so.cache.

That's the *intended* behaviour but I haven't tested it yet.
