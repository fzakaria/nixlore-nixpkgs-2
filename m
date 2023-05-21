From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt dnsmasq conflicts with normal dnsmasq
Date: Sun, 21 May 2023 18:25:43 +0000
Message-ID: <227070.c1556250314@nixpkgs.nixlore.dev>
In-Reply-To: <227070@nixpkgs.nixlore.dev>
References: <227070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227070#issuecomment-1556250314
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dnsmasq instance forked by libvirt plays nice by setting dnsmasq configuration option `bind-dynamic` -- but to run `services.dnsmasq.enable` you must also set that in services.dnsmasq.extraConfig (or `bind-interfaces`).

It would be good if we could use https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md style config for services.dnsmasq; then we could perhaps default to `bind-interfaces`?
