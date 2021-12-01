From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 01 Dec 2021 07:27:24 +0000
Message-ID: <133984.c983364087@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-983364087
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zkjanus, I've pushed more tests, and should have fixed the `buildsrht/logs: No such file or directory` (not tested whether it's enough to write/read the logs though). Beware that I've not fixed `buildsrht-worker` above this because I do not use this service, and it is taking tens of minutes to start on my computer which induces a painful development cycle.
Should you want to fix `buildsrht-worker`, you may hack those tests with something like:
```command
$ nix -L build -f nixos/tests/sourcehut.nix driverInteractive
$ result/bin/nixos-test-driver --interactive
>>> start_all()
>>> machine.shell_interact()
systemctl status buildsrht
```

I may or may not find the time to add other tests for the other services.
