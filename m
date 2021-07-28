From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Wed, 28 Jul 2021 21:48:41 +0000
Message-ID: <131356.c888643801@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-888643801
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would warn against doing something like that. Adguard home expects its own configuration file to be writeable by it. Adding it to the store will break altering the configuration from the web interface and the service will fail to start when it needs to do a schema upgrade on the config file.

I personally do not care about being able to edit it in the web UI, some other modules do that as well [`services.home-assistant.configWritable`](https://search.nixos.org/options?channel=21.05&show=services.home-assistant.configWritable&from=0&size=50&sort=relevance&query=services.home-assistant.configWritable) as an example.

> I think this is why I made it live under `/var/lib` rather than `/etc`. It's more like mutable state.

Is there a reason this wouldn't work with a `system.activationScripts` or `systemd.tmpfiles.rules` and just copy it to that location, like some other modules do it? That way it stayes editable but you can manage it with nix.
