From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 21 Feb 2021 11:41:15 +0000
Message-ID: <113244.c782843741@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-782843741
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `services.redis.bind` has a type defined as `type = with types; nullOr str; `. and the description says:

Added a default.

> As far as I can see, this module automatically also turns onn postgres, cron, redis and postfix, am I right?

@matthewbauer Correct. This is using `mkOverride 999` so any stronger override should allow one to fairly easily ensure those remain off. There are settings options as well in things like `"git.sr.ht".connectionstring` that should make it possible to have remote services, but I've not tested that yet. This PR has only been tested as a single machine deployment of the stack. Applied your fixups, thanks!
