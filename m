From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Wed, 17 Jun 2020 21:23:20 +0000
Message-ID: <90462.c645632554@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-645632554
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome :)

Interesting, looks like ofborg is experiencing the same cookie issue you were seeing on hydra: https://logs.nix.ci/?key=nixos/nixpkgs.90462&attempt_id=4491813c-4b62-4904-8daf-4cf3ef7ec73e. That's weird, I do not experience that on my machine.

You can now run the test on ofborg by pushing to this branch (see the `ejabberd.passthru.tests` check), I'll let you find a workaround for that :)

[Edit]: the ARM test succeeded: https://github.com/NixOS/nixpkgs/pull/90462/checks?check_run_id=782114907. Looks like a flakiness issue. You're probably right regarding the delay.

Question: do we have a way to trigger a systemd target when the service is ready to receive some requests? That'll be a better fix as it would make sure we won't be subject to any flakyness in the future, regardless of the service boot time.
