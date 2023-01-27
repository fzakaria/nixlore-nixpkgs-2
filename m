From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 27 Jan 2023 10:21:10 +0000
Message-ID: <207758.c1406300793@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1406300793
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. what is the usecase for `extraRules` and `extraDeletions` considering everything is manageable through `.tables` and thus handled automatically? Same thing for the `flushRulesets` option.

I agree `extraRules` and `extraDeletions` is unnecessary when using `.tables`. But we should allow users to opt out the automatic management of tables and just use ruleset.

How about keeping the `flushRulesets` option and disable `.tables` options when it's true?

> 2. I guess we need to flag all the various modules that currently manipulate the firewall but assume iptables.

Yes. Modules using `extraCommands` or `extraStopCommands` have been listed in #207758. We have an assertion for these. Some other modules might manipulate iptables at runtime, which is not easy to find.
