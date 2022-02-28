From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Mon, 28 Feb 2022 19:48:09 +0000
Message-ID: <162260.c1054603512@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-1054603512
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the network config system is currently not well set up to have static configuration (like your route) depend on dynamic configuration (like gateways taken from dhcp). this may be a configuration that's possible with networkd, but with the scripted setup you're probably best off adding a fragment to `networking.dhcpcd.runHook` that adds your route when the interface is fully configured
