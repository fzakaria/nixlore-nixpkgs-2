From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 15:11:53 +0000
Message-ID: <216710.c1434784086@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1434784086
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use --use-remote-sudo as a fallback? I am using that with an increased sudo timeout and think it should be better than running nix as root.

This change pretty much enables the `use-remote-sudo` behavior by default when

1. Deploying to localhost, and
2. User running nixos-rebuild is not root

With this change, if you run `nixos-rebuild switch` as a non-root user, the only commands executed as root will be `nix-env` and then `switch-to-configuration`.

And no, `--no-auto-sudo` does not override `--use-remote-sudo`; the lack of it enables automatic use of `sudo` which could previously done by passing `--use-remote-sudo` in some situations.

> Can this write flake.lock files with sudo?

No, all evaluation and realization happen without sudo, as they do with `--use-remote-sudo`.
