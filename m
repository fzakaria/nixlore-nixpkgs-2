From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Jun 2021 19:36:56 +0000
Message-ID: <106862.c860940907@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860940907
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man Should we just do that by default in the ACME modules, for all name server modules in nixpkgs?

The intention of this ticket was to find some way to do so. Adding the dependency to the renew services isn't the problem, it is knowing what the system resolver is as @sbourdeauducq points out.

> I meant that we'd write a mkIf for all of them

I don't want the burden of maintaining and tracking that on ACME, nor do I want to transparently create a dependency which DNS server module maintainers might not be aware of. We also aren't the only thing that suffers from this issue. Ideally, I want to put the solution in the DNS modules.

The simplest solution I've been able to think of is a `local-resolver.target` declared by all DNS server modules which could be used in situations like this. It would avoid the need to maintain a list in ACME and it can be used by other things.

I don't know how @arianvp's [suggestion](https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-744274632) of a socket activated DNS server would work - mostly because I don't know enough about systemd sockets to understand how that could be used to wait on a local resolver, nor how much work it would be to implement per DNS server. It does sound like the best solution on principal.
