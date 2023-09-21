From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Thu, 21 Sep 2023 09:11:32 +0000
Message-ID: <253764.rc1332738234@nixpkgs.nixlore.dev>
In-Reply-To: <253764.rc1330385908@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.rc1330385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1332738234
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -477,11 +477,6 @@ in {
>            "xiaomi_ble"
>            "yalexs_ble"
>          ];
> -        componentsUsingPing = [
> -          # Components that require the capset syscall for the ping wrapper
> -          "ping"
> -          "wake_on_lan"
> -        ];

`ping` from iputils needs `capset`[1] syscall[2] and `setuid`[3] syscall.

`capset` and `setuid` are included by `@system-service`, but are excluded by `~@privileged`.  I have added them back.  As a result, ping does not crash.

[1]: https://github.com/iputils/iputils/blob/8d1acb6d95731ce1b2c7ee1c361bccfaa0918487/ping/ping_common.c#L114
[2]: https://github.com/iputils/iputils/blob/8d1acb6d95731ce1b2c7ee1c361bccfaa0918487/ping/ping_common.c#L118C1-L118C1
[3]: https://github.com/iputils/iputils/blob/8d1acb6d95731ce1b2c7ee1c361bccfaa0918487/ping/ping_common.c#L123
