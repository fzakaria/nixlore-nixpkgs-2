From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: improve configFile creation
Date: Thu, 27 Jan 2022 22:08:52 +0000
Message-ID: <156547.c1023682666@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547#issuecomment-1023682666
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The setting `dns.bind_host` is not required after version `v0.106.0`

Because it gets changed to `dns.bind_hosts` (which will be a list). I'd still prefer to not set a default value (especially when it's a list). Otherwise, `cfg.host` will be added to the list, even if the user sets a different value (for `bind_hosts`) and this can lead to the DNS being exposed on an undesired interface. Making it hard to do so by accident is IMHO important, to prevent amplification attacks in bad network configurations.
