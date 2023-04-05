From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 05 Apr 2023 03:41:40 +0000
Message-ID: <222536.c1496878002@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1496878002
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble getting multiple SSIDs working.  I'm probably just doing something wrong due to a lack of understanding.  It seems to not like `wlan1-1`.  Openwrt is able to do it on my 5Ghz interface so I don't think it's a hardware issue.

My (simplified) config
```nix
{
  services.hostapd = {
    enable = true;
    radios = {
      # 2.4GHz
      wlp4s0 = {
        hwMode = "g";
        networks = {
          wlp4s0 = {
            ssid = "AP 1";
            authentication.saePasswordsFile = "path/to/file";
          };
          wlp4s0-1 = {
            ssid = "AP 2";
            authentication.saePasswordsFile = "path/to/file2";
          };
        };
      };

      # 5GHz
      wlan1 = {
        hwMode = "a";
        networks = {
          wlan1 = {
            ssid = "AP 1";
            authentication.saePasswordsFile = "path/to/file";
          };
          wlan1-1 = {
            ssid = "AP 3";
            authentication.saePasswordsFile = "path/to/file2";
          };
        };
      };
    };
  };
}
```
Hostapd logs
```
Apr 04 20:22:21 router hostapd[15239]: Could not read interface wlan1-1 flags: No such device
Apr 04 20:22:21 router hostapd[15239]: nl80211: Driver does not support authentication/association or connect commands
Apr 04 20:22:21 router hostapd[15239]: nl80211: deinit ifname=wlan1-1 disabled_11b_rates=0
Apr 04 20:22:21 router hostapd[15239]: Could not read interface wlan1-1 flags: No such device
Apr 04 20:22:21 router hostapd[15239]: nl80211 driver initialization failed.
Apr 04 20:22:21 router hostapd[15239]: wlan1-1: interface state UNINITIALIZED->DISABLED
Apr 04 20:22:21 router hostapd[15239]: wlan1-1: AP-DISABLED
Apr 04 20:22:21 router hostapd[15239]: wlan1-1: CTRL-EVENT-TERMINATING
Apr 04 20:22:21 router hostapd[15239]: hostapd_free_hapd_data: Interface wlan1-1 wasn't started
Apr 04 20:22:21 router hostapd[15239]: wlp4s0-1: interface state UNINITIALIZED->DISABLED
Apr 04 20:22:21 router hostapd[15239]: wlp4s0-1: AP-DISABLED
Apr 04 20:22:21 router hostapd[15239]: wlp4s0-1: CTRL-EVENT-TERMINATING
Apr 04 20:22:21 router hostapd[15239]: hostapd_free_hapd_data: Interface wlp4s0-1 wasn't started
Apr 04 20:22:21 router systemd[1]: hostapd.service: Main process exited, code=exited, status=1/FAILURE
```
