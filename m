From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 16:54:09 +0000
Message-ID: <253764.rc1330436225@nixpkgs.nixlore.dev>
In-Reply-To: <253764.rc1330385908@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.rc1330385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1330436225
X-GitHub-Login: mweinelt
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

Yes, `ping` does not seem to need capset any longer after this. I'm not quite sure why wakeonlan would make ping crash. I did in fact try the arguments the upstream uses, but couldn't reproduce.

So I think the requested changes are fine for now, and I'll probably get back to this some other day.
