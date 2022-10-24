From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 15:54:07 +0000
Message-ID: <191768.c1289245491@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1289245491
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New PR open at #197585
cc @delroth @pschyska @Ma27 


> @KFearsoff Great, thank you ;-) FWIW, I think `server.protocol` needs to be defined because the modules does something extra for `server.protocol = "socket"`. Maybe just make it `types.str`?

It actually isn't used anywhere. But I think using `types.enum` is more fitting here, and it doesn't cost a lot. I don't think that `server.protocol` will be updated in anything but major Grafana updates, and those need more care anyway.
