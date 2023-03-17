From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireshark: set the correct capabilities
Date: Fri, 17 Mar 2023 13:27:52 +0000
Message-ID: <221643.c1473845395@nixpkgs.nixlore.dev>
In-Reply-To: <221643@nixpkgs.nixlore.dev>
References: <221643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221643#issuecomment-1473845395
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> according to https://man7.org/linux/man-pages/man7/capabilities.7.html
> 
> ```
> CAP_NET_ADMIN
>               Perform various network-related operations:
>               * interface configuration;
>               * administration of IP firewall, masquerading, and
>                 accounting;
>               * modify routing tables;
>               * bind to any address for transparent proxying;
>               * set type-of-service (TOS);
>               * clear driver statistics;
>               * set promiscuous mode;
>               * enabling multicasting;
>               * use [setsockopt(2)](https://man7.org/linux/man-pages/man2/setsockopt.2.html) to set the following socket options:
>                 SO_DEBUG, SO_MARK, SO_PRIORITY (for a priority outside
>                 the range 0 to 6), SO_RCVBUFFORCE, and SO_SNDBUFFORCE.
> ```
> 
> which means it could change the firewall and routing tables.`set promiscuous mode` looks interesting though. No opinion one way or the other

This is mainly for [changing monitor mode](https://www.wireshark.org/lists/wireshark-dev/201711/msg00025.html) directly from wireshark. [There is an option](https://user-images.githubusercontent.com/9322502/146369128-66bdc755-6546-41ee-ae31-b0dc45e3c652.png) inside wireshark. This makes it possible, https://github.com/NixOS/nixpkgs/pull/221476 is also required.
