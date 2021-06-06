From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memoryAllocator: error while loading shared libraries: libstdc++.so.6
Date: Sun, 06 Jun 2021 08:06:58 +0000
Message-ID: <125415.c855357916@nixpkgs.nixlore.dev>
In-Reply-To: <125415@nixpkgs.nixlore.dev>
References: <125415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125415#issuecomment-855357916
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m found work variant:
```
  security.apparmor.includes."local/bin.ping" = ''
    include "${pkgs.apparmorRulesFromClosure {} [pkgs.stdenv.cc.cc.lib]}"
  '';
```
Needed add `include "${pkgs.apparmorRulesFromClosure {} [pkgs.stdenv.cc.cc.lib]}"` to `nixos/modules/security/apparmor/profiles.nix` ?
