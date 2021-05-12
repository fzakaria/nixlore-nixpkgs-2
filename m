From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Wed, 12 May 2021 23:38:40 +0000
Message-ID: <122665.c840171141@nixpkgs.nixlore.dev>
In-Reply-To: <122665@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#issuecomment-840171141
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, on further examination you're fully running the tests, and it looks like you're running into the `-frandom-seed` issue. That's largely caused by some foolishness in how Terra selects a linker for compilation, and is something my team has a fix for. You should grab all our changes from `tcompiler.cpp`, honestly. There's another thing in there, as well, adding an ugly workaround for a game-breaking issue with CPU detection sometimes failing. 

We'll have it into Terra's master as soon as I clean up the current problems arising from standardizing how LuaJIT is fetched, rather than using the current manual download-and-build.
