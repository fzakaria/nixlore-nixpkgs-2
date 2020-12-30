From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 16:00:38 +0000
Message-ID: <107957.c752672486@nixpkgs.nixlore.dev>
In-Reply-To: <107957@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#issuecomment-752672486
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `systemd.services.nixos-upgrade` needs to be altered too to include `after = [ "network-online.target" ];` (and maybe `"network.target"` too? I am not sure if only `"network-online.target"` is sufficient), otherwise the service will fail during restart because of the lack of network access.

https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ says:
```
Cut the crap! How do I make sure that my service starts after the network is really online?

Well, that depends on your setup and the services you plan to run after it (see above). If you need to delay you service after the network is up, include

After=network-online.target
Wants=network-online.target

in the .service file.
```

So, I do what it says.
