From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:43:16 +0000
Message-ID: <221075.c1467076666@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467076666
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in favour of that, but then what do we set as the user of the tmpfiles?
> 
> If the user sets a different `user` for a specific session, then `greeter` will not match anymore and ReGreet will fail to write its files there.
> I think it's safe to use `config.services.greetd.settings.default_session.user` though.

I would agree. Check that the `services.greetd.settings ["default_session" "user"]` attribute path exists, if it does not, use a default. I need to see the greetd module in a moment to determine how they handle the user for the daemon though, before I'm certain about this approach.
