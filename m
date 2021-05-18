From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd does not wait for network device to appear
Date: Tue, 18 May 2021 12:36:22 +0000
Message-ID: <98741.c843134009@nixpkgs.nixlore.dev>
In-Reply-To: <98741@nixpkgs.nixlore.dev>
References: <98741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98741#issuecomment-843134009
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same problem on a Raspberry Pi 3B non-plus. The workaround suggested by @matthias-t works for me, however, I'm unable to SSH into my machine afterwards. `ifconfig` shows that it brought up the interface `eth0` but acquired some weird IP address that is not included in the subnet of my router. The kernel ring buffer also shows this error message:

`ERROR::assign_and_init_hc:1434: assign_and_init_hc: Failed to allocate memory to handle non-dword aligned buffer case`
