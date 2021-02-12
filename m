From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Fri, 12 Feb 2021 00:49:49 +0000
Message-ID: <106413.c777894674@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#issuecomment-777894674
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha I was super confused for a minute but now I see what the issue was. See the semicolon at the end of this line?
https://github.com/NixOS/nixpkgs/blob/ede9879e64b9cf477c5f1677601421d2d4dc1bf2/pkgs/applications/audio/cdparanoia/default.nix#L32
That actually goes into the shell, and is what keeps the first `cp` command from being appended as an arg to `unset`. Somewhere along the line I lost that semicolon and ofborg started complaining.

I kind of want to get rid of this weird trick and just put the `unset` command in its own multiline string, although doing so does cause a mass rebuild. Up to you I guess.
