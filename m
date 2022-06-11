From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: startWhenNeeded doesn't work in 22.05 release
Date: Sat, 11 Jun 2022 18:13:27 +0000
Message-ID: <175478.c1152975197@nixpkgs.nixlore.dev>
In-Reply-To: <175478@nixpkgs.nixlore.dev>
References: <175478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175478#issuecomment-1152975197
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a breaking change in systemd 250. What's already listening on that port is systemd itself. 
Look at the resulting unit:
```
# /etc/systemd/system/mpd.socket
[Socket]
ListenStream=%t/mpd/socket
ListenStream=6600
Backlog=5
KeepAlive=true
PassCredentials=true

[Install]
WantedBy=sockets.target

# /nix/store/mm11dpa8y451j5njcrsmsy0nm6xdd4i3-system-units/mpd.socket.d/overrides.conf
[Unit]

[Socket]

ListenStream=127.0.0.1:6600
```
I'm not sure if the previous behavior was correct, but in v249 our override was actually overriding the `ListenStream` value from the upstream unit. Now, in v250, it's simply being added to a list of socket addresses. It obviously fails as both are trying to listen on the same port.
