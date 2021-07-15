From: "stefanDeveloper" <stefanDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 WiFi not recognized on NixOS
Date: Thu, 15 Jul 2021 21:58:23 +0000
Message-ID: <130280.c881038651@nixpkgs.nixlore.dev>
In-Reply-To: <130280@nixpkgs.nixlore.dev>
References: <130280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130280#issuecomment-881038651
X-GitHub-Login: stefanDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oke, I found out what my actual problem was:

After checking my network controller, it turned out that I have an `Realtek Semiconductor Co. Ltd Device 8852`. By the help of [this](https://askubuntu.com/questions/1336379/network-driver-for-realtek-8852-20-10) I had to include `rtw89` as following in my configuration:

```yaml
boot.extraModulePackages = [config.boot.kernelPackages.rtw89];
```

However, this nixospkgs is still unstable, and therefore you have to update your channel to unstable.
Regarding the issue, I'll close it.
