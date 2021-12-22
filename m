From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 19:35:09 +0000
Message-ID: <151795.c999816833@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999816833
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin yes, dhcpcd does not function properly (not at all in fact) with privsep enabled and `environment.memoryAllocator.provider` set to something other than `libc` or `scudo`. this new check is intended to prevent people hosing their system by accident.

we've tested the available allocators in VM tests, only libc and scudo are compatible with privsep. for other allocators dhcpcd had to be built without privsep or not used at all.
