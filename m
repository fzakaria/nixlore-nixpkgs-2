From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: Add `networking.fqdnOrHostName`
Date: Sat, 15 Oct 2022 09:49:50 +0000
Message-ID: <194759.c1279708360@nixpkgs.nixlore.dev>
In-Reply-To: <194759@nixpkgs.nixlore.dev>
References: <194759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194759#issuecomment-1279708360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, this PR is purely refactoring, centralizing existing logic, but it seems the option descriptions need some clarification.

> I don't understand how we can use it, because `networking.fqdn` must be set

The `fqdn`  value is not accessed when it is not available. `fqdn` requires a `hostName` and a `domain`, but `fqdnOrHostName` will return a simple `hostName` when the `domain` (and therefore `fqdn`) are not available.

> in which case do you have a hostname but not a fqdn without getting the error above?

`networking.fqdnOrHostName` is for applications that want some sort of identifier for the machine, but do not care whether it's part of a nicely configured domain.

Applications that expect a "properly" resolvable name should keep using `fqdn` instead of the new option, to make sure `domain` is set.
