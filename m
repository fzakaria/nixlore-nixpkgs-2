From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ipfs: Fix startup after unclean shutdown.
Date: Thu, 09 Sep 2021 08:43:36 +0000
Message-ID: <137113.c915886253@nixpkgs.nixlore.dev>
In-Reply-To: <137113@nixpkgs.nixlore.dev>
References: <137113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137113#issuecomment-915886253
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly,
- Sometimes you want to shut down ipfs (with `systemctl stop ipfs` ?), however ipfs takes a little too long to respond, so systemd sends it a kill signal.
- When trying to restart the service after an unclean shutdown ipfs hangs. This PR aims at enabling start after an unclean shutdown.

The root cause of why ipfs fails to stop gracefully is still to be figured out, correct?
Also if we want to test this and be sure that the shutdown will be aggressive, it's better to use `pkill ipfs`, correct? Just in case a systemctl stop shuts it down gracefully on our machine.
