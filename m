From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Wed, 18 Jan 2023 12:41:30 +0000
Message-ID: <188719.c1386996140@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1386996140
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with the following udev rules:

```
{
  services.udev.extraRules = ''
    SUBSYSTEM=="usb",ATTRS{idVendor}=="1a6e",GROUP="dialout"
    SUBSYSTEM=="usb",ATTRS{idVendor}=="18d1",GROUP="dialout"
  '';
}
```

However, it's not nicely packaged up, it should be possible to add something like
```
passthru.rules = writeTextDir "lib/udev/rules.d/edgetpu.rules" ''
...
''
```
to de derivation and then add `services.udev.packages = [ pkgs.libedgetpu.rules ];`
