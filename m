From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 16:30:37 +0000
Message-ID: <253764.rc1330409182@nixpkgs.nixlore.dev>
In-Reply-To: <253764.rc1330385908@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.rc1330385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1330409182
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

> vm-test-run-home-assistant> hass # [   57.916967] audit: type=1326 audit(1695139385.306:3): auid=4294967295 uid=286 gid=286 ses=4294967295 subj=kernel pid=1426 comm="ping" exe="/nix/store/0

From the test log, the command `ping` crashed.

> Please restore the list without ping here.

Does this imply `ping` does not crash in the test?  I am a bit confused.
