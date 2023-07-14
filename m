From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: fix expression position calculation
Date: Fri, 14 Jul 2023 05:26:30 +0000
Message-ID: <243346.c1635293379@nixpkgs.nixlore.dev>
In-Reply-To: <243346@nixpkgs.nixlore.dev>
References: <243346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243346#issuecomment-1635293379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I found this in the process of trying to work on flake support. It's easy to get a hacky thing working, but what we really need is a link between a built system and the configuration that produced it (the source path of the flake may be an adequate approximation given hostname, but there's stuff like `#anotherhost` or `--expr` or whatever too). That doesn't seem too intractable on the face of it, but it requires wiring things up and it's not clear to me what the best way to do it is.

Of course, `nixos-option` doesn't handle the edge cases perfectly either, so it's probably fine to do something that works in most cases. But it would be nice to be able to do better and I'm not sure what the ideal way of going about it is. Maybe `nixos-option` should just take parameters to specify the configuration to look at and have defaults like `nixos-rebuild` does (`/etc/nixos#<hostname>` and so on).
