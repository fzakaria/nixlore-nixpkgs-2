From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubo: default installation gives `null` `API` field instead of some unix domain socket
Date: Fri, 11 Aug 2023 11:06:20 +0000
Message-ID: <248447.c1674575247@nixpkgs.nixlore.dev>
In-Reply-To: <248447@nixpkgs.nixlore.dev>
References: <248447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248447#issuecomment-1674575247
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it works on my machine and in the NixOS tests. One of the NixOS tests only has `services.kubo.enable = true;` and `services.kubo.autoMount = true;` options set. `autoMount` does quite a lot but I didn't see anything obvious why this should affect the API settings. But maybe it does make a difference and maybe I specified some additional option on my machine makes it also work there. I'll try to reproduce it with just the enable option set in the next couple days.
On one machine `ipfs config show` shows that the `API` field is set to `null` and yet Kubo starts without a problem and `RPC API server listening on /unix/run/ipfs.sock` can be seen in the log.
According to a comment at the top of, [ipfs-api.socket](https://github.com/ipfs/kubo/blob/54ac8124c3bf2a19ebfd60f9a5edcea943c7b392/misc/systemd/ipfs-api.socket), "Enabling this [socket file] will *completely override* any API listeners configured in your config.". NixOS enables this socket file and overrides `ListenStream` with `%t/ipfs.sock` (which is `/run/ipfs.sock`) plus whatever the user has set in `services.kubo.settings.Addresses.API`. What I don't know is how systemd communicates this information to Kubo but this seems to work.
So in conclusion, I would think that setting the `API` field to `null` in the Kubo config doesn't matter because `ipfs-api.socket` is enabled, which should override this and specify a socket for the API.
