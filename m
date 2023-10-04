From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Wed, 04 Oct 2023 13:30:25 +0000
Message-ID: <257728.c1746884279@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1746884279
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like a change in selenium behavior. I got it working by explicitly setting path to `chromium` (and not `chrome`). 
```
>>> from selenium import webdriver
>>> from selenium.webdriver.chrome.options import Options
>>> opts = Options()
>>> opts.binary_location = "/run/current-system/sw/bin/chromium"
>>> d = webdriver.Chrome(opts)
>>> d.get("https://nixos.org")
```
So yeah sorry it was an issue on my end. The PR is good to go. Thanks!
