From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: improve configFile creation
Date: Thu, 27 Jan 2022 22:18:03 +0000
Message-ID: <156547.c1023693615@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547#issuecomment-1023693615
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it gets changed to `dns.bind_hosts` (which will be a list). I'd still prefer to not set a default value (especially when it's a list). Otherwise, `cfg.host` will be added to the list, even if the user sets a different value (for `bind_hosts`) and this can lead to the DNS being exposed on an undesired interface. Making it hard to do so by accident is IMHO important, to prevent amplification attacks in bad network configurations.

Isn't this the best option, that way it can easily be set with `services.adguardhome.host` and `services.adguardhome.port`? Otherwise, I think it's kinda strange the same option can be set through `services.adgaurdhome.settings` and the mentioned ones, which is even more confusing.

https://github.com/NixOS/nixpkgs/blob/e6fd3a24ee84da143d177fb0339bfdb3a7985dc2/nixos/modules/services/networking/adguardhome.nix#L15-L22

---

**Edit**: I just read the config again and I see why setting `dns` settings is stupid, since that is the `bind_host` and `bind_port` of the dns server and not the web interface. Is the new version acceptable?
