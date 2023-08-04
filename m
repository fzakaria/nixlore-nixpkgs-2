From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Fri, 04 Aug 2023 17:34:37 +0000
Message-ID: <246923.c1665960830@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1665960830
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most important issue here is, do we still use /run/current-system/sw or something else to prefix the specified manpage paths (at least as a default value for settings.manPath)? If we were to choose a certain prefix, is our reason good enough?

We are addressing this problem *by default* by using `MANPATH` set via `profileRelativeSessionVariables` which solves the problem. Users can set `settings.manPath` at their own peril and we can default to `[ ]` (so no `manpath` directive in `man.conf`).

The question is, of course, if there's a situation where we would need to have a `manpath` set in `man.conf`.
