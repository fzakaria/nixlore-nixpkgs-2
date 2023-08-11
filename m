From: "Jorropo" <Jorropo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubo: default installation gives `null` `API` field instead of some unix domain socket
Date: Fri, 11 Aug 2023 18:08:30 +0000
Message-ID: <248447.c1675179564@nixpkgs.nixlore.dev>
In-Reply-To: <248447@nixpkgs.nixlore.dev>
References: <248447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248447#issuecomment-1675179564
X-GitHub-Login: Jorropo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx I wasn't aware we even had this feature (or that you could use systemd to configure application sockets in the first place).

We have a simple incorrect `listeners[0]` assumption which is panicking since kubo is configured without listeners.

However this is fed by `listeners, err := sockets.TakeListeners("io.ipfs.api")` which tries to load [something like `ipfs-api.socket`](https://github.com/ipfs/kubo/blob/54ac8124c3bf2a19ebfd60f9a5edcea943c7b392/misc/systemd/ipfs-api.socket) as you linked. So if you have a `"API": null` but use something like `ipfs-api.socket` it should work (AFAIT).
I can't test experimentally that feeding the API through systemd works right now, I'll report later, but it seems to me that the `ipfs-api.socket` like config is not applied somehow.
