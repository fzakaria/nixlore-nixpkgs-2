From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Wed, 25 Aug 2021 12:54:16 +0000
Message-ID: <135533.c905475791@nixpkgs.nixlore.dev>
In-Reply-To: <135533@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#issuecomment-905475791
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah sorry, you are right, I misread your diff. This indeed belongs in there, although I'd suggest the function should not take an attribute set, but instead two arguments: `withCFlags = flags: stdenv:` to be more consistent with the rest of the adapters.
> 
> The functions suggested in [#135533 (comment)](https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694717057) OTOH belong somewhere else since they interact with packages, not `stdenv`s.


@sternenseemann I made an attrset on the advice of @cleverca22 who suggested the errors are more appropriate when you don't supply one of the arguments. If I were to do it like you suggested, then it would not be clear in the error message *which* argument was missing. This way, it will fail and report in the log that "compilerFlags" or "stdenv" is missing, by name.
