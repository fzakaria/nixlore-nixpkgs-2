From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restartTriggers doesn't work for user services
Date: Mon, 11 Aug 2025 10:19:07 +0000
Message-ID: <246611.c3174094889@nixpkgs.nixlore.dev>
In-Reply-To: <246611@nixpkgs.nixlore.dev>
References: <246611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246611#issuecomment-3174094889
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale.

AFAIK, `switch-to-configuration` (and its successor `switch-to-configuration-ng`) only manages stopping, reloading, restarting and starting of services under `/etc/systemd/system`, whereas home-manager activation only handles user services under `${configHome}/systemd/user`. There’s no tool managing user services under `/etc/systemd/user`, so options like `systemd.user.services.<name>.reloadTriggers` have no effect.

cc @jmbaur
