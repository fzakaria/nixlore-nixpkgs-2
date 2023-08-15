From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: fix pulse audio streaming support
Date: Tue, 15 Aug 2023 18:42:27 +0000
Message-ID: <246851.c1679420591@nixpkgs.nixlore.dev>
In-Reply-To: <246851@nixpkgs.nixlore.dev>
References: <246851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246851#issuecomment-1679420591
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -gui and -cli binaries look like internal implementation details from the documentation so wrapping the entry point to work makes sense.

I think https://github.com/janbar/noson-app/blob/master/noson-app.in#L25 is the only thing that stops wrapping just the main application from working. That one requires engaging upstream or patching in place.

Pushed a version including `wrapProgram`.
