From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fxload does not support USB3 devices using the -fx3 flag
Date: Tue, 08 Nov 2022 07:39:38 +0000
Message-ID: <200152.c1306759651@nixpkgs.nixlore.dev>
In-Reply-To: <200152@nixpkgs.nixlore.dev>
References: <200152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200152#issuecomment-1306759651
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the implementation of `fxload` under `libusb` here: https://github.com/libusb/libusb/blob/master/examples/fxload.c

not sure if this is something that should be added to `libusb` by compiling also the examples... 

Something like: 

```nix
hardware.libusb = { 
  enable = true;
  examples = true;
};
```
or as exist today
```nix
environment.systemPackages = [
  libusb
  fxload # current old one
];
```
