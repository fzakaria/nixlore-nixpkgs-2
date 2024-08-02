From: "nebez" <nebez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Fri, 02 Aug 2024 16:13:46 +0000
Message-ID: <160289.c2265727948@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-2265727948
X-GitHub-Login: nebez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having this issue in my Docker containers. `FROM nixos/nix:latest` has been failing for ~a few weeks now on a fresh machine with no docker cache, didn't think much of it and relied on the docker cache.

After losing the docker cache, I have been unable to rebuild my images at all. Stuck at `copying path '/nix/store/[...]' from 'https://cache.nixos.org'...` indefinitely.

Pinning my tags to `FROM nixos/nix:2.20.0` fixed it. Will debug more later.
