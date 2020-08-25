From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test systemd-networkd-ipv6-prefix-delegation broken
Date: Tue, 25 Aug 2020 11:26:11 +0000
Message-ID: <96188.c679967089@nixpkgs.nixlore.dev>
In-Reply-To: <96188@nixpkgs.nixlore.dev>
References: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679967089
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir have you read https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679266668? If that's the case than it should make sense to e.g. assign `2001:db8::1` instead of `2001:db8::` to `eth1` of `isp` so that `router` can actually ping `isp` (instead of itself).

I'm not sure though if this fixes the `ping` problem that got introduced by the `iputils` bump as well but it seems like something that we should fix in any case to make sure that the test works as expected.
