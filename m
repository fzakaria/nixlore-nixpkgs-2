From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network RFC: use kernel DHCP
Date: Thu, 01 Dec 2022 13:21:30 +0000
Message-ID: <203750.c1333763506@nixpkgs.nixlore.dev>
In-Reply-To: <203750@nixpkgs.nixlore.dev>
References: <203750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203750#issuecomment-1333763506
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a good way to go at it is:

- keep the existing way to perform DHCP
- offer the kernel DHCP way through an experimental flag `boot.initrd.networking.useKernelDHCP`
- have a NixOS test to check this works ~fine
- documentation in release notes on this

Let's merge after we hit those points and we can collect feedback on how it works and deprecated one or the other way if that makes sense at all.
