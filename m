From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Thu, 05 Oct 2023 19:22:55 +0000
Message-ID: <258968.c1749509811@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1749509811
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it does reference python:

```
matthew@xin ~/D/nixpkgs (add-uhd-with-utils)> nix-store --query --references ./result
/nix/store/905gkx2q1pswixwmi1qfhfl6mik3f22l-glibc-2.37-8
/nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib
/nix/store/d834dlcbmagn5h1mggvwm8axmhi6r3x2-python3-3.10.12-env
/nix/store/g0ffqxqwpk5dgjnca16d55v473axb1cx-libusb-1.0.26
/nix/store/ibdxq15h123wv3cyvpqvdidw13vd1b83-boost-1.81.0
/nix/store/pswa9hvssjg11mjk97a2610ayinanijq-uhd-4.4.0.0
```

I could create a new package `uhdMinimal` with utils disabled, then modify the minimal gnuradio components to use that if that would work?
