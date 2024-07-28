From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portunus doesn't just listen on localhost in NixOS
Date: Sun, 28 Jul 2024 13:01:26 +0000
Message-ID: <221678.c2254511652@nixpkgs.nixlore.dev>
In-Reply-To: <221678@nixpkgs.nixlore.dev>
References: <221678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221678#issuecomment-2254511652
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it would depend on how well you trusted that LAN. I'm no longer trying to use Portunus, but I believe you will need to adjust:

```systemd.service.portunus.environment.PORTUNUS_SERVER_HTTP_LISTEN```

to setup the environment to launch Portunus as you see fit for your architecture. It is currently hardcoded as:

```PORTUNUS_SERVER_HTTP_LISTEN = "127.0.0.1:${toString cfg.port}";```

See [portunus.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/misc/portunus.nix).

We had different PRs on how to fix this issue, and there wasn't really any discussion on the fix, so I don't know if anyone objects to exposing the option. Perhaps you should lobby for exposing a configuration option or create a PR.
