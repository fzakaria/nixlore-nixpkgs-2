From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: whitelist addr-family `AF_UNIX`
Date: Fri, 03 Dec 2021 18:02:55 +0000
Message-ID: <148471.c985721422@nixpkgs.nixlore.dev>
In-Reply-To: <148471@nixpkgs.nixlore.dev>
References: <148471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148471#issuecomment-985721422
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.

> Looks a bit weird because permitting AF_INET and AF_INET6 is done by the module above. Not sure if we should maybe duplicate it for clarity's sake? Other than that, LGTM +1

Left an explanatory comment. Adding it explicitly doesn't seem like a good idea because either we'll duplicate the AF_INET* values in the final .service file (due to `listOf`'s merging behavior) or we'll set it with `mkForce` which may be unexpected for people using `mkForce` to specify their own values.
