From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: links from manuals to source code
Date: Wed, 13 Jul 2022 10:41:26 +0000
Message-ID: <184982.c1203718560@nixpkgs.nixlore.dev>
In-Reply-To: <184982@nixpkgs.nixlore.dev>
References: <184982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184982#issuecomment-1203718560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, linking the source is like giving up. This is a technical non-solution to the social problem of contributors and maintainers not thinking about communicating their work.

Linking all the right code and maintaining the correct line numbers takes a lot of effort that would be better spent on actual documentation that addresses user needs and teaching contributors how to find code themselves. Teach a man to fish.

One small trick to help with this, is to remove all user-focused inline comments from scripts and expressions and replace them by links to the relevant documentation files. This solves the root cause of the problem:

> the source code is the single source of truth, and oftentimes the only one.

Please consider how other serious projects implement documentation. Why don't docker or postgres or git link to their sources? I'd say Nix is contrarian enough as it is, and we don't need to emphasize experimentation in the area of documentation. We just need to catch up to the standard.

> should help advanced users solve problems

Advanced users will already have developed the skill to navigate a code base.

> ease onboarding of potential contributors.

There's some potential for this, which is why I'm not entirely opposed to this idea. We already link NixOS modules in our documentation and we could do the same for packages and `lib` functions. Crucially these _don't_ bitrot because they're extracted from the source. The remaining areas are stdenv, hooks and other logic, which I think are too important not to document them properly.

I'm not going to stop anyone from implementing the technical solutions suggested in this issue, but I will ask them to reflect critically whether they're trying to be effective at improving documentation, or whether they're implementing a passion project, which may be ok.
