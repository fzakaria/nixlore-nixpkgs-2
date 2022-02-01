From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: allow grouping derivations into explicit layers
Date: Tue, 01 Feb 2022 11:10:25 +0000
Message-ID: <157670.c1026728326@nixpkgs.nixlore.dev>
In-Reply-To: <157670@nixpkgs.nixlore.dev>
References: <157670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157670#issuecomment-1026728326
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general idea is ok, but would be subsumed by the more general pr https://github.com/NixOS/nixpkgs/pull/122608

To summarize other solutions:

1. current solution: prioritize most-referenced store paths; does a bad job because it ignores size
2. #122608: allows all solutions to exist behind one interface
3. idea: optimize for minimal layer difference (in bytes) given _any_ one-byte change in output. Seems like the right function to optimize for when the goal is to optimize redeployment instead. Effect on cross-image sharing is unknown, but seems to be of lesser importance.
4. idea: just put the largest store paths in their own layers. This was the reason why reversing solution 1 has led to an improvement for some

I don't think we should merge changes to the layering interface until we have a general solution. An implementation of such a general interface has been implemented in #122608 but needs to be cleaned up.
