From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 19:57:50 +0000
Message-ID: <141991.c946116245@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-946116245
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you could fork Nix and make a daemon that writes to the store and the daemon that starts the builds separate processes with different sandboxing

I don't even know if this would help much as attacking the build daemon itself probably could lead to full compromise and attacking the daemon that writes to the store would probably also lead to a full compromise.

Maybe it would reduce the attack surface minimally but I don't really know. Also as you said it would increase the complexity.

Actually I think this is a pretty hard problem as the attack surface seems comparably large. Fuzzing / security audits would probably be really worth it.
