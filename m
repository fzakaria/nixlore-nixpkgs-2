From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: upgrade to wlroots 0_15
Date: Wed, 24 May 2023 10:39:03 +0000
Message-ID: <229711.c1560877502@nixpkgs.nixlore.dev>
In-Reply-To: <229711@nixpkgs.nixlore.dev>
References: <229711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229711#issuecomment-1560877502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into it but `"-display gtk,gl=on"` is probably not supported for NixOS VM tests. From the man page:
```
gtk    Display video output in a GTK window. This interface provides drop-down menus and other UI elements to configure and control the VM during runtime. Valid parameters are:
[...]
gl=on|off : Use OpenGL for displaying
```

AFAIK we cannot use those options as NixOS VM tests must be able to run on headless servers.

See also:

https://github.com/NixOS/nixpkgs/blob/8c21138ebea5b1d2abb7230de521c5508724b0cd/nixos/lib/test-driver/test_driver/machine.py#L151-L153

PS: I hope that upstream can release a new version soon, which would be much better for Nixpkgs, but it doesn't look like it... :o
