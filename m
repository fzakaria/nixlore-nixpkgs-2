From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: add bind_interface listener option, fix assertion messages
Date: Sun, 15 May 2022 06:01:45 +0000
Message-ID: <172983.c1126867416@nixpkgs.nixlore.dev>
In-Reply-To: <172983@nixpkgs.nixlore.dev>
References: <172983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172983#issuecomment-1126867416
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern is that by just checking `eth0` you aren't actually ensuring that `bind_interface` was specified correctly in the mosquitto conf at all. The reason being that a listener block `{ port = 1889; }` will result in `listener 1889`, which will listen on all interfaces including `eth0`. So if the `bind_interface` command is mis-specified (omitted, written wrong, doesn't actually apply to the listener in question, etc) then the test won't catch that.

Or to put it another way, `bind_interface` doesn't mean "bind to this interface", it means "_don't_ bind to any other interface but this one", and so we should be testing that it's not binding to other interfaces. But we do still need the `eth0` test to make sure we're actually listening _somewhere_.
