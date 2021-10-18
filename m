From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 16:58:40 +0000
Message-ID: <141991.c945974413@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945974413
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***@***.*** Honestly, I am not sure, never met such an omnipotent daemon.

Doesn't any distribution have an option to install some updates automatically? Whatever daemon manages this, has the same issue of effective omnipotence. Which is indeed often abused in supply chain security attacks…

> Nevertheless, I believe it is possible to start with an adversary with rw access to nix-daemon.socket similar to docker.

Presumably, if the attacker manages to create a socket of type Nix should not create, i.e. make a syscall with parameters that cannot be passed by simply taking a wrong branch, we have a code injection of some kind (which is most likely a game over), what am I missing here? But sure, taking wrong branch / opening file in a wrong way / something like that could happen, measures that protect about that could be of some use.

>I have doubts, is that true? I mean the capabilities of nix-daemon should be separate, no?

Separate from what? It surely restricts what is available to builds, but as it spawns them they cannot have more than the daemon has. I guess you could fork Nix and make a daemon that writes to the store and the daemon that starts the builds separate processes with different sandboxing, but this is a lot of work and not on the level of the service file. Protocol audit and fuzzing could surely be useful in any case, no question there.
