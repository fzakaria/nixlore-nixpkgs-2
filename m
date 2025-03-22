From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't mount iphone
Date: Sat, 22 Mar 2025 21:03:24 +0000
Message-ID: <152592.c2745710079@nixpkgs.nixlore.dev>
In-Reply-To: <152592@nixpkgs.nixlore.dev>
References: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592#issuecomment-2745710079
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install these packages:

```nix
environment.systemPackages = with pkgs; [
  gvfs # GNOME only
  ifuse
  libimobiledevice
];

services.usbmuxd.enable = true;

```

Then execute the following commands:

```bash
idevicepair pair
mkdir -p ~/iPhone
ifuse ~/iPhone
```
