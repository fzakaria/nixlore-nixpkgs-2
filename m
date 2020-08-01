From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgres Add syslog option
Date: Sat, 01 Aug 2020 14:23:32 +0000
Message-ID: <94231.c667539716@nixpkgs.nixlore.dev>
In-Reply-To: <94231@nixpkgs.nixlore.dev>
References: <94231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94231#issuecomment-667539716
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse I just saw yeah, but I didn't want to break backward compatibility, and I also like having the types, there are several fields which are simply weird booleans or enums. But you're right, it's pretty much a one to one mapping.

The problem with applying type checking to less commonly used configuration values (ie. making them options) is that you end up replicating the **entire** configuration file eventually. See https://github.com/NixOS/rfcs/pull/42 for an interesting discussion on the pros and cons of options vs a single `settings` option (for less common configuration). This RFC is likely to become the recommendation to module authors going forward.
