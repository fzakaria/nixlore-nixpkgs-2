From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 12:52:59 +0000
Message-ID: <120526.c828430325@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-828430325
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out, I had to add
```
{
  systemd.services.home-assistant.serviceConfig.DeviceAllow = [
    "/dev/serial/by-id/usb-Silicon_Labs_HubZ_Smart_Home_Controller_3120005E-if01-port0 rw"
    "/dev/serial/by-id/usb-Silicon_Labs_HubZ_Smart_Home_Controller_3120005E-if00-port0 rw"
  ];
}
```
DeviceAllow doesn't actually show up in the unit, but it is actually implied by `ProtectClock=true`, which I guess does `DeviceAllow=char-rtc r` behind the scenes. That was a bit confusing. It doesn't show up in `systemd analyze security` either, but maybe the purpose of that is to show what is explicitly done? I wonder if there is a way to show the actual enforced set of rules.
