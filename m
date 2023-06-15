From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Thu, 15 Jun 2023 14:28:09 +0000
Message-ID: <237544.c1593176460@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1593176460
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka thank you for taking the time to explain!

Personally I only do manual stuff with postgres once per year when the new version comes out, but I understand your point.

On the account of the crash when both postgres and gitea are updated, I do think that however using requires fixes the problem. Because postgres is a service of type notify, systemd will wait until it is fully started before starting gitea.

You rightfully pointed out though that this is definitely a trade-off. Manual maintenance gets more complicated, but there are no crashes on an update of postgres (which to be fair happens maybe 4 times per year).

At this point I think I would still use the previous solution I proposed, I think. The idea is that doing manual work is understandably something that should be done with care so it's okay if it gets a little harder. Whereas a simple system update should produce a crash and having the user go through the config to understand that this is expected. You expect things to be hard on a manual update vs you don't expect updating your system to cause any crash.

I do understand that this is a tradeoff, so happy to go with what is collectively judged best though.
