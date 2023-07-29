From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sat, 29 Jul 2023 01:12:33 +0000
Message-ID: <244775.c1656503875@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1656503875
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes but the using with lib; in a limited scope like meta is definitely not a problem.

I am being more radical: `with` should not be treated as a "factorization trick" like `a*b+a*c=a*(b+c)`.

In this sense, a rule with no margin for exceptions (_never use nested with_, _never use global with_) are easy to follow and easy to reason about.
Trying to define "small enough scopes" will eventually blow up because of the vagueness of this concept.
