From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memoryAllocator: error while loading shared libraries: libstdc++.so.6
Date: Sat, 05 Jun 2021 18:27:05 +0000
Message-ID: <125415.c855277737@nixpkgs.nixlore.dev>
In-Reply-To: <125415@nixpkgs.nixlore.dev>
References: <125415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125415#issuecomment-855277737
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin, this is likely due to `environment.memoryAllocator.provider` adding in `/etc/ld-nix.so.preload` the `jemalloc` library, itself depending on `libstdc++.so.6`, both being normally not needed by `ping` (be it `inetutils`'s `ping` or `iputils`' `ping`) hence not allowed in the default relevant AppArmor profile: `bin.ping`.

Please note that this option has a warning that it "may result in instability, data loss and/or service failure" not only because of an experimental allocator but also because of its fundamental departure from what Nix tries to achieve: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-727896254

Now, if this problem is indeed due to a too restrictive AppArmor profile, you can add AppArmor rules to `security.apparmor.includes."local/bin.ping"` which creates the `/etc/apparmor.d/local/bin.ping` file, loaded by the `bin.ping` profile. See for instance this done [here](https://github.com/NixOS/nixpkgs/blob/163f88aff8911ee81f2038bc409c2e41d9e35823/nixos/modules/services/torrent/transmission.nix#L364) with `local/bin.transmission`.

Adding this config snippet may be enough (I've not tested it though):
```
security.apparmor.includes."local/bin.ping" = ''
  include "${pkgs.apparmorRulesFromClosure {} [pkgs.jemalloc]}"
'';
```
But you might have to use `journalctl -b --grep audit | aa-logprof -f /dev/stdin` to get any remaining missing rules.
