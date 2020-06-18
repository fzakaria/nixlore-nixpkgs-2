From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Thu, 18 Jun 2020 06:36:12 +0000
Message-ID: <90462.c645810410@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-645810410
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Ingo,

> Then regarding a more robust solution: I was under the impression that
> `wait_for_unit` waits till the unit is in "active" state. But
> apparently ejabberd creates the cookie file only after systemd
> believes the unit to be active...

Systemd will consider the unit active once the ExecStartPre script has
been executed and until the ExecStart script is running.

Without any further tweaking, systemd won't know anything about the
internal state of the application. IE. whether the service finished its
initialization procedure and is able to process incoming requests. The
Erlang VM-based apps are well known for having a pretty long boot time,
that's probably the issue we're hitting here.

> Perhaps the correct fix would actually amend the systemd unit to
> create a placeholder cookie file before starting up ejabberd?

I don't think this is the solution we're looking for. I think we should
rather make sure the Ejabberd is indeed responsive before quering it.

I see two solutions here.

1. We accept the fact the service might take some time to boot and fail
   to respond for a brief amount of time. In that case, we could replace
   the server.succeed here [1] with wait_until_succeeds.
2. We create a ejabberd-wait-online oneshot service that'll be triggered
   once the service gets online first. Something similar to [2]. You can
   then wait for this unit in the test. The question then is what's the
   condition to consider Ejabberd online. I can't really answer that :)

The solution 1 would be a nice way to fix the test. The solution 2 would
take that a step further and would create a new target you could
potentially use in some real world deployments; at the cost of being a
bit more costly to implement. I have no idea whether it worth the
trouble or not.

[1] https://github.com/NixOS/nixpkgs/blob/b20f9112d263e574672c004d6e2775d06ebb1fb7/nixos/tests/xmpp/ejabberd.nix#L255
[2] https://github.com/NixOS/nixpkgs/blob/b20f9112d263e574672c004d6e2775d06ebb1fb7/nixos/modules/system/boot/networkd.nix#L1207
