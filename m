From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Wed, 12 Oct 2022 13:29:46 +0000
Message-ID: <191357.c1276177388@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1276177388
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed wiki and set it to 128M in kernelParams. Found out that `nixos-hardware` sets it properly in device tree. Removed that, now only `plasma-remotecontrollers` dumped core, and I see some error on TV. It looks like it's related to this in journal:

```
Oct 12 13:20:52 nixos-raspi-4 xsession[1193]: kf.plasma.quick: QJsonValue(array, QJsonArray(["file:///nix/store/5mzpvpvabg73nwbrzl7051hcc749l2qm-plasma-bigscreen-5.26.0/share/plasma/plasmoids/org.kde.mycroft.bigscreen.homescreen/contents/ui/main
.qml:196:13: Type Indicators.KdeConnect unavailable","file:///nix/store/5mzpvpvabg73nwbrzl7051hcc749l2qm-plasma-bigscreen-5.26.0/share/plasma/plasmoids/org.kde.mycroft.bigscreen.homescreen/contents/ui/indicators/KdeConnect.qml:15:1: module \"org.kde.kdeconnect\" is not installed"]))
```
