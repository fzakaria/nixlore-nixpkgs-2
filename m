From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memoryAllocator: error while loading shared libraries: libstdc++.so.6
Date: Sun, 06 Jun 2021 07:27:12 +0000
Message-ID: <125415.c855353091@nixpkgs.nixlore.dev>
In-Reply-To: <125415@nixpkgs.nixlore.dev>
References: <125415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125415#issuecomment-855353091
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And does not work with a hardened profile:
```
  imports = [
    <nixpkgs/nixos/modules/profiles/hardened.nix>
...
```
```
cat /etc/ld-nix.so.preload
/nix/store/afihhz6qs3c4d2sc6f4w0m6ygzllhj0n-malloc-provider-scudo/lib/libclang_rt.scudo-x86_64.so
```
```
ping ya.ru
/run/wrappers/bin/ping: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
