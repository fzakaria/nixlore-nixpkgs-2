From: "WojciechSadowski" <WojciechSadowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permission issue with ksysguard
Date: Sat, 10 Aug 2024 06:41:56 +0000
Message-ID: <138611.c2279758163@nixpkgs.nixlore.dev>
In-Reply-To: <138611@nixpkgs.nixlore.dev>
References: <138611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138611#issuecomment-2279758163
X-GitHub-Login: WojciechSadowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that ksysguard needs the cap_net_raw capability. https://discuss.kde.org/t/in-system-monitor-why-the-app-specific-upload-download-rates-might-not-work/5860/5

To get plasma-systemmonitor to show the app-specific download/upload rates I added the following to my configuration:
```
security.wrappers.plasma-systemmonitor = {
  source = "${pkgs.kdePackages.plasma-systemmonitor}/bin/plasma-systemmonitor";
  capabilities = "cap_net_raw+ep";
  owner = "root";
  group = "root";
};
```
