From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 13:42:18 +0000
Message-ID: <237544.c1589346778@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589346778
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sleep timer will just delay restarts after a crash and won’t give any guarantees about the availability of PostgreSQL. Letting it crash and restart is a valid way of handling it in rare corner cases like a system update. The service itself might correctly react to missing services like PostgreSQL, but if not a simple crash + restart is absolutely OK, we have them for a reason. The restart also fixed it for you as stated in the original post. That is what restarts/retries are for. I guess that you don’t have any problems during normal operation.

If I am altering my system declaratively I want everything to start correctly and automatically. If I am however doing manual imperative state changes, I want that every command does exactly what I expect it to do. Strong dependencies like requires break this and my system won’t behave like expected. They add unforeseen side effects to normally very clear commands and which never is a good thing. A `systemctl stop postgresql` should do exactly that. If I want more services to be stopped I will simply add them to the prompt.

With requires/wants stopped services will be started again without my knowledge or consent. Which can be disastrous especially since systemd offers a multitude of ways for activating services. Like timers, socket activation, restarts, watch dog, inotify events, dependencies to other services, …

Wants is not recommended for a more robust system. It is just more robust or better said less damaging than requires. Watchdogs, restarts and monitoring will help to achieve a more robust system without adding a ton of hidden dependencies and complexity.
