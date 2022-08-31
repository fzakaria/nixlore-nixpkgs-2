From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: remove ? null from inputs, remove with lib
Date: Wed, 31 Aug 2022 02:05:45 +0000
Message-ID: <183753.c1232364193@nixpkgs.nixlore.dev>
In-Reply-To: <183753@nixpkgs.nixlore.dev>
References: <183753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183753#issuecomment-1232364193
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the reason for this change?

I need to be able to disable pcsclite to avoid a dependency on spidermonkey (through polkit) on my ARM systems. `enableMinimal` is not usable because it basically breaks the package by removing gpg-agent.

I think we should either fix `enableMinimal` so it produces a package useful for things besides systemd, or add back some other way of trimming the dependencies.
