From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot get wiki-js git storage working.
Date: Sat, 24 Dec 2022 09:57:55 +0000
Message-ID: <206964.c1364501256@nixpkgs.nixlore.dev>
In-Reply-To: <206964@nixpkgs.nixlore.dev>
References: <206964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206964#issuecomment-1364501256
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Globally installed packages are not available to systemd units by default. You can take a look at the path of a unit by looking at the `Environment=PATH=...` line from `systemctl cat wiki-js.service`.

This should be solvable by adding `git` to `systemd.services.wiki-js.path`. If that works for you, feel free to file a PR!
