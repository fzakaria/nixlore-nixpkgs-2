From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: add support for aarch64
Date: Mon, 12 Dec 2022 18:05:30 +0000
Message-ID: <202798.c1346971188@nixpkgs.nixlore.dev>
In-Reply-To: <202798@nixpkgs.nixlore.dev>
References: <202798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202798#issuecomment-1346971188
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pmenke-de, you're indeed right on the missing `else if` case, the whole change originated from a private fork and I missed to copy that over.

For the rest, the `libusb` is actually needed on aarch64, see the log output:

```
searching for dependencies of /nix/store/n15kbx7z69m3yr7nkjfq5zzrdg5svcph-sdrplay-3.07.1/lib/libsdrplay_api.so.3.07
    libstdc++.so.6 -> found: /nix/store/8f0fyy8853qiv4y0ms6sd1jaxhiyq9rd-gcc-9.5.0-lib/lib
setting RPATH to: /nix/store/8f0fyy8853qiv4y0ms6sd1jaxhiyq9rd-gcc-9.5.0-lib/lib
setting interpreter of /nix/store/n15kbx7z69m3yr7nkjfq5zzrdg5svcph-sdrplay-3.07.1/bin/sdrplay_apiService
searching for dependencies of /nix/store/n15kbx7z69m3yr7nkjfq5zzrdg5svcph-sdrplay-3.07.1/bin/sdrplay_apiService
    libusb-1.0.so.0 -> found: /nix/store/g9nyqi7fdvp7hx2z177r47g8q8f5c1rj-libusb-1.0.26/lib
    libstdc++.so.6 -> found: /nix/store/8f0fyy8853qiv4y0ms6sd1jaxhiyq9rd-gcc-9.5.0-lib/lib
setting RPATH to: /nix/store/g9nyqi7fdvp7hx2z177r47g8q8f5c1rj-libusb-1.0.26/lib:/nix/store/8f0fyy8853qiv4y0ms6sd1jaxhiyq9rd-gcc-9.5.0-lib/lib
auto-patchelf: 0 dependencies could not be satisfied
```
