From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcutil: Install udev rool to allow group-based monitor brightness setting
Date: Tue, 30 Jun 2020 21:17:37 +0000
Message-ID: <91771.c652049020@nixpkgs.nixlore.dev>
In-Reply-To: <91771@nixpkgs.nixlore.dev>
References: <91771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91771#issuecomment-652049020
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create a `hardware.ddcutil.enable` option to install the rule, but It's fairly trivial to do manually. I don't have an ad-hoc group for i2c but I'm using wheel, in any case it's just
```
services.udev.extraRules = ''
  # allow admin use of i2c devices
  ACTION=="add", KERNEL=="i2c-[0-9]*", GROUP="wheel", MODE="666"
'';
```
