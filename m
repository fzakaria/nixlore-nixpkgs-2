From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Mon, 29 Jul 2024 12:46:34 +0000
Message-ID: <230588.c2255839729@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-2255839729
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifically, when referencing an input, which flake should it come from? Should it refer to the flake where the module is defined, or should it refer to the flake that imports it?

definitely a good point and now that i think about it resolving this issue would either make rigid assumptions which go entirely against the spirit of this PR (and proper dependency management) **or** likely introduce a bunch of new syntax for specifying "channels" which sounds messy

> This is an instance of the main problem with path lookups, which is that they provide an extra, global context (global state if you will) that is hard to define and manipulate.
>
> Meanwhile we have a lambda calculus inspired language, in which these things can already be expressed more explicitly and hermetically, without path lookups. In other words, we replace an redundant, problematic, underdeveloped feature by reuse of the well developed core language.

well put, point taken

> significant opportunity cost
> If we get it wrong again, we are likely to be stuck with it, or half-stuck like flakes.

indeed! and let me stress that i really appreciate the perspective you have brought to the [nix](https://github.com/NixOS/nix) project... i read every meeting update summary posted on discourse and i will take this opportunity to thank you for your contributions to that team, specifically in the form of advocating for what is needed to make this ecosystem thrive :heart:
consider my posts here an opportunity for me to learn, not an opportunity for me to make recommendations and tell you how important my less than informed opinions are :hand_over_mouth:

> Speaking of flakes, a complete solution to the problem would also involve dependency version management built into flakes and/or the module system.
>
> I guess it would help to talk about a specific example and how first class dependency management might look (ie using a library to implement it), **but I feel like I'm already getting way off topic here.**

\> *emphasis added by me* <

off topic? yes and no. from a practical perspective, sure. by from a less practical perspective? you're right on topic, aren't you? you indirectly mention a more fundamental problem in this PR and suggest a solution which comes short of a real solution like "first class dependency management" which sounds absolutely lovely... but there are only so many hours in a day and sometimes we have to be pragmatic about solving problems... so i guess we're back to "off topic" :wink:
