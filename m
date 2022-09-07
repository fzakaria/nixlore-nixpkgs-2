From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Wed, 07 Sep 2022 03:54:15 +0000
Message-ID: <168092.c1238877358@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1238877358
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang Nah, I haven't tried that yet and for it might not work at all. Sorry, should have made that clear. My guess is coming from two places:

- The cloudflare's blog mentioned that they are using Rust
- Reading the log messages, it indeed seems to be written using Rust.

> I have performed the changes, but right now I don't have a way to test it yet.

You can test it like this. See the systemd logs of that service and make sure that the logs with `DEBUG` lines aren't present:

```
❯ journalctl -u warp-svc.service | tail
Sep 07 09:22:05 arya warp-svc[987]: 2022-09-07T03:52:05.412Z DEBUG main_loop: warp::warp_service: Routes changed:
Sep 07 09:22:05 arya warp-svc[987]: NewNeighbour; Destination: 192.168.0.1;
Sep 07 09:22:06 arya warp-svc[987]: 2022-09-07T03:52:06.417Z DEBUG main_loop: warp::warp_service: Entering main loop arm arm="route_change"
Sep 07 09:22:10 arya warp-svc[987]: 2022-09-07T03:52:10.533Z DEBUG main_loop: warp::warp_service: Routes changed:
Sep 07 09:22:10 arya warp-svc[987]: NewNeighbour; Destination: 192.168.0.1;
Sep 07 09:22:11 arya warp-svc[987]: 2022-09-07T03:52:11.537Z DEBUG main_loop: warp::warp_service: Entering main loop arm arm="route_change"
Sep 07 09:22:11 arya warp-svc[987]: 2022-09-07T03:52:11.537Z DEBUG main_loop: warp::warp_service: Routes changed:
Sep 07 09:22:11 arya warp-svc[987]: NewNeighbour; Destination: 192.168.0.1;
Sep 07 09:22:12 arya warp-svc[987]: 2022-09-07T03:52:12.541Z DEBUG main_loop: warp::warp_service: Entering main loop arm arm="route_change"
Sep 07 09:22:25 arya warp-svc[987]: 2022-09-07T03:52:25.156Z DEBUG boringtun::noise::timers: KEEPALIVE(PERSISTENT_KEEPALIVE)
```

That being said, I don't think this should be a blocker for this PR. We should get this merged and do subsequent improvements separately.
