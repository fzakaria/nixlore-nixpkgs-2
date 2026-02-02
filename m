From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 02 Feb 2026 11:21:31 +0000
Message-ID: <225601.c3834531239@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3834531239
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that the port that is randomly chosen by i2pd will be firewalled unless you disable the NixOS firewall completely or blanket open a range of ports that i2pd can choose which is quite big so it's not much different from disabling the firewall.

Ah, I see. I haven't considered it running on a white ip.

> But even if this PR adds a way to secretly specify the i2pd port, it will still be static and it will still have to be specified in plain text in the firewall rule definition because as far as I know the NixOS firewall module doesn't support secrets.

> The only correct way to handle this from the privacy perspective in my opinion would be to have an openFirewall option in the i2pd module that somehow finds out which port i2pd opened and then dynamically opens it using nixos-firewall-tool or other networking.firewall.backend agnostic tool during runtime if networking.firewall.enable is true.

NixOS doesn't want you to know this, but you can open a port yourself by simply calling iptables (or nixos-firewall-tool) directly from whatever service you would use to choose a port at runtime, just like firewall.service does :)
