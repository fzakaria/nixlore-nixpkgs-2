From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: provide a pre-made kernel signing key
Date: Thu, 24 Dec 2020 16:30:51 +0000
Message-ID: <107524.c750922846@nixpkgs.nixlore.dev>
In-Reply-To: <107524@nixpkgs.nixlore.dev>
References: <107524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107524#issuecomment-750922846
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I'm in favor of this. I get the reproducibility aspect, but now if someone turns on signature enforcement in their config (e.g. with `linuxManualConfig`) I'd say it's a reasonable assumption that this would lead to a kernel for which you cannot build modules later and load them. As in, you can only load modules from that kernel build.

As is, this assumption would not be true anymore, in fact anyone could build modules and load them.

Maybe this could be conditional on the relevant signature enforcement options? IIRC the kernel build already uses the module system to do that kind of config matching magic in other places.
