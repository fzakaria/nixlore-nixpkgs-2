From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:23:34 +0000
Message-ID: <221075.c1467053159@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467053159
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would work if it was a standalone program capable of displaying itself

Ah, yes, I missed that. I mistakenly referenced my own config using `tuigreet` when writing that example.

With this in mind, I would like to move the discussion to an adjacent issue:

The purpose of `services.greetd.enable` when this module otherwise affects the behavior of `greetd` in no way. As you say yourself, ReGreet is standalone, and theoretically someone in the world may want to reset `greetd.enable = false` for some reason.

Since getting this module to work in tandem with `greetd` requires much more explicit configuration, I would vote to remove the configuration line, as it serves no purpose (?) without more elaboration.

The user of this module must opt-in to usage of `greetd`, regardless of `services.greetd.enable` being set. We may as well make this requirement explicit.
