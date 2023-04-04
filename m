From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 04 Apr 2023 05:34:11 +0000
Message-ID: <222536.c1495371256@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1495371256
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work!  I wish I discovered this a bit sooner before I delved into hostapd.

OpenWRT has some pretty nice auto configure scripts to automatically set the capabilities and calculates the center frequency.  Without those extra values openwrt calculates and adds to the hostapd config, I wasn't able to get high speeds.  I did make an ugly script that amends the hostapd configuration to add these capabilities by querying the hardware at service start but it is incomplete and definitely not ready to show off. I think a cool follow up to this PR might be to add some auto configure magic. :)

I do have a question about the configuration format.  Here's an example:

```nix
{
    services.hostapd = {
      enable = true;
      radios = {
        wlan1 = {
          hwMode = "a";
          countryCode = "US";
          networks.wlan1 = {
            ssid = "tower";
            authentication.saePasswords = [{ password = "pass"; }]; 
          };
        };
      };
    };
}
```

It seems a bit odd to me that `wlan1` is specified twice.  Hostapd's config format is... terrible so maybe there's a need for it but otherwise I see maybe an alternative or two.  Some other ideas that don't repeat the wireless interface.

```nix
{
    services.hostapd = {
      enable = true;
      radios = {
        wlan1 = {
          hwMode = "a";
          countryCode = "US";
          networks = [  # use an array
            {
              ssid = "tower";
              authentication.saePasswords = [{ password = "pass"; }]; 
            }
          ];
        };
      };
    };
}
```

```nix
{
    services.hostapd = {
      enable = true;
      radios = {
        wlan1 = {
          hwMode = "a";
          countryCode = "US";
          networks.tower = { # the SSID is the key;  I assume all networks *must* have an SSID right?
            authentication.saePasswords = [{ password = "pass"; }]; 
          };
        };
      };
    };
}
```
