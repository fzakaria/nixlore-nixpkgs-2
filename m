From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Thu, 02 Jul 2020 15:16:41 +0000
Message-ID: <91730.c653067928@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-653067928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these links symlinks don't matter too much if build systems ask pkg-config about which library to link against. For `libusb`:

```
❯ nix-shell -p pkgconfig -p libusb

[nix-shell:~]$ pkg-config --libs libusb
-L/nix/store/kjw25n365v4iw4n399dmpphrx197fs89-libusb-compat-0.1.5/lib -lusb

[nix-shell:~]$ pkg-config --libs-only-l libusb
-lusb
```

This means it'll look for `libusb.so`.
