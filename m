From: "dpkp" <dpkp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Tue, 24 Mar 2026 22:04:12 +0000
Message-ID: <258141.c4121699700@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-4121699700
X-GitHub-Login: dpkp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, I had this problem as well but the root cause was that a copy of the docker.service unit had been installed to my home directory ~/.config/systemd/user/docker.service and it pointed at a stale daemon.json in the nix store. Removing the docker.service file from my ~/.config/systemd/user/ directory reverted the service back to the nixos-managed unit (/etc/systemd/user/docker.service symlink into /nix/store), which then pointed docker at the daemon.json file with the updated settings.
