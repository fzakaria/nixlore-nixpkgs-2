From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Thu, 08 Apr 2021 01:41:41 +0000
Message-ID: <110863.c815384447@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-815384447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hass # [    4.109957] mosquitto[761]: 1617846007: The 'bind_address' option is now deprecated and will be removed in a future version. The behaviour will default to true.
hass # [    4.110884] mosquitto[761]: 1617846007: The 'port' option is now deprecated and will be removed in a future version. Please use 'listener' instead.
hass # [    4.112071] mosquitto[761]: 1617846007: mosquitto version 2.0.10 starting
hass # [    4.112542] mosquitto[761]: 1617846007: Config loaded from /nix/store/mkrjj35ij3hld114h3gz4x2cmkiyxj2d-mosquitto.conf.
hass # [    4.114645] mosquitto[761]: 1617846007: Warning: ACL pattern '#' does not contain '%c' or '%u'.
hass # [    4.117063] mosquitto[761]: 1617846007: Opening ipv4 listen socket on port 1883.
hass # [    4.117545] mosquitto[761]: 1617846007: mosquitto version 2.0.10 running
```

Two deprecation warnings, which should probably have been addressed in this pull request. @prusnak @SuperSandro2000 

And probably my issue: A warning for the ACL pattern `topic readwrite #`. Great.

https://github.com/eclipse/mosquitto/commit/39170d11815e94600ffa334206fe5836726df2e2
