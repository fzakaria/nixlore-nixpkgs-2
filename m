From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gajim broken since 21.05
Date: Wed, 04 Aug 2021 18:05:37 +0000
Message-ID: <132632.c892862605@nixpkgs.nixlore.dev>
In-Reply-To: <132632@nixpkgs.nixlore.dev>
References: <132632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132632#issuecomment-892862605
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that python3.8 is linked against glibc 2.31 while the desktop environment is linked against 2.32 and loading the qt rendering modules fail.
To be honest, this happens every time on a nixos upgrade that some of my programs fail due glibc problems. It is so annoying that NixOS for reason beyond my logical understanding, does not simple compile everything against the same glibc. It is so frustrating that I start to question my OS choice :(
If you update libc, then you do it everywhere at the beginning of the OS cycle, not somewhere in between....
