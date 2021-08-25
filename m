From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Wed, 25 Aug 2021 22:04:09 +0000
Message-ID: <125545.c905907149@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-905907149
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay after making a new user and testing, the following three files exist in /etc/NetworkManager
- `<ssid1>.nmconnection` - has permissions set to my main user
- `<ssid1>-<hash>.nmconnection` - has permissions set to my test user
- `<ssid2>.nmconnection` - has no permissions set (so it auto connects even if I dont log in)

By running `diff <ssid1>.nmconnection <ssid1>-<hash>.nmconnection`, the only differences are the uuid and permissions.

So, I believe that `/etc/NetworkManager/system-connections` is not causing the issue

Note: in my test account, I can see both the networks from `<ssid1>-<hash>` and `<ssid2>` as expected.
