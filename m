From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Wed, 29 Jun 2022 10:19:09 +0000
Message-ID: <163030.c1169803284@nixpkgs.nixlore.dev>
In-Reply-To: <163030@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#issuecomment-1169803284
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newAM previously I asked

> Has this been tested in combination with `docker`?

Now I'm going to ask: Has this been testing without `docker`... like on a project that just has a simple `Makefile`?
I upgraded last night and my CI won't run without this added to my configuration:
```
  # required
  systemd.services.github-runner.serviceConfig.SystemCallFilter = lib.mkForce [ ];

  # complains heavily without this
  systemd.services.github-runner.serviceConfig.ProcSubset = lib.mkForce "all";
```

My CI runs a standard `Makefile` and is failing as early as some pre-commit hooks that are integrated with `nix`.
