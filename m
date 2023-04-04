From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 04 Apr 2023 10:12:09 +0000
Message-ID: <222536.c1495703340@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1495703340
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems a bit odd to me that wlan1 is specified twice

The first occurence specifies the radio, the second on the bss. It looks that way, because hostapd requires `interrface=` for the first bss, but `bss=` for every following bss.


```
          networks = [  # use an array
```

We decided against that, because values below arrays are terrible to reference.
