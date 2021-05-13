From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: Add `dynamicEndpointRefreshSeconds` option
Date: Thu, 13 May 2021 15:45:02 +0000
Message-ID: <121331.c840649518@nixpkgs.nixlore.dev>
In-Reply-To: <121331@nixpkgs.nixlore.dev>
References: <121331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121331#issuecomment-840649518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about this instead - leave the exiting units alone and then have a simple timer + oneshot that runs the `wg set wg0 peer` bit?

@peterhoeg I am not in favour of it, because timers + oneshot do not work well with reliable automation:

* It is not easy to determine whether the DNS update loop is currently "running" or not. I need that for my NixOps setups; for example, I need other services to shut down if the Wireguard refresh stops working.
  Systemd gives us tools like `Requires`, `BindsTo` etc, to run something when a `simple` service is up, but none of those work well with timers and oneshots.
* systemd timers [have bugs that stop them from working after a while](https://github.com/systemd/systemd/issues/6680#issuecomment-435597174), which I have already observed on NixOS in production, and which I cannot afford on important fundamental infrastructure services like VPN.

> turning the regular oneshot service into `simple` + sleep gives me a slightly bad taste in the mouth

That surprises me a bit -- I found it quite sensible that a "do it once" configuration turns into a `oneshot`, and a "do it permanently" configuration turns into a `simple`.

We could make a separate `simple` service though (with a different name), if that would be preferred, e.g. `wireguard-${interfaceName}-peer-${unitName}-refresh` or so.
