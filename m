From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 16:14:19 +0000
Message-ID: <253764.rc1330385908@nixpkgs.nixlore.dev>
In-Reply-To: <253764.patch.759ec1113d0a@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.patch.759ec1113d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1330385908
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

Please restore the list without `ping` here.
