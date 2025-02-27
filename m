From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Thu, 27 Feb 2025 10:57:32 +0000
Message-ID: <111852.c2687604637@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-2687604637
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eventually the easiest way would be to enforce user setting docker.exposePortsIptables = true/false which passes the dockerd options. Then user must turn aware of it.

In principle, yes. In practice, can we trust Docker to not break this?

>**It is not possible to completely prevent Docker from creating iptables rules,** and creating rules after-the-fact is extremely involved and beyond the scope of these instructions. ([source](https://docs.docker.com/engine/network/packet-filtering-firewalls/#prevent-docker-from-manipulating-iptables))

Bit of a red flag there — IMO such a statement is sufficient reason to seek the solution at another layer of the stack, rather than trying to bend the interface between `dockerd`/`iptables` into the required shape. Not sure what that'd look like, though, or what our affordances are in the situation (while `iptables` remains a mystery to me, people who are fluent with it may consider the problem trivial, idk)

The most self-contained solution that comes to mind is a config option to automatically wrap the Docker daemon in QEMU/KVM, or perhaps in `systemd-nspawn`, and expose it via `docker context` + entirely custom routing config between `WAN<->host<->VM`. Sounds like a tall order to implement, and might seem like overkill to people used to different distros — but somewhat similar to how they get it working on windows/macos.
