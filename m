From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use remote $PATH in buildHostCmd
Date: Wed, 10 Feb 2021 19:12:45 +0000
Message-ID: <107684.c776944871@nixpkgs.nixlore.dev>
In-Reply-To: <107684@nixpkgs.nixlore.dev>
References: <107684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107684#issuecomment-776944871
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the point is that `$PATH` won't be expanded locally (e.g. on the system executing the `ssh`), but on the remote system, which is why `$PATH` is surrounded in single-quotes -- to prevent bash from expanding it to the local host's `$PATH`.

e.g. the `PATH` will look like `/nix/store/......../bin:$PATH` and not e.g. `/nix/store/........./bin:/run/wrappers/bin:/home/vin/.nix-profile/bin:/etc/profiles/per-user/vin/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin` (from the host system).

TL;DR: It's expected the single quotes prevent expansion on the local system. Compare `ssh <somehost> echo $PATH` with `ssh <somehost> echo '$PATH'`.
