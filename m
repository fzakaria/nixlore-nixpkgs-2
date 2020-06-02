From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix configuration on aarch64
Date: Tue, 02 Jun 2020 23:30:56 +0000
Message-ID: <89356.c637860608@nixpkgs.nixlore.dev>
In-Reply-To: <89356@nixpkgs.nixlore.dev>
References: <89356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89356#issuecomment-637860608
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because on aarch64 `haveDell` gets evaluated to `false` and therefore the `dell` plugin doesn't get built and the  `/nix/store/fwupd-.../etc/fwupd/remotes.d/dell-esrt.conf` file doesn't get installed, so we end up with a symlink in `/etc` pointing to a non-existent `/nix/store/fwupd-.../etc/.../dell-esrt.conf` file.

The failure to open the symlink causes the `fwupd` service to fail to start.
