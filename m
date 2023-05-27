From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Sat, 27 May 2023 21:25:11 +0000
Message-ID: <210452.c1565689892@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1565689892
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative, if you have the `nix-command` **experimental** feature is to do which can catch less hits if OpenSSL is manipulated strangely:
```
cd /etc/nixos
NIXPKGS_ALLOW_INSECURE=1 nix why-depends $(nix-instantiate --strict "<nixpkgs/nixos>" -A system) $(nix-instantiate --strict "<nixpkgs>" -A openssl_1_1)
```
Example on my "live" system:
```
nix why-depends /run/current-system /nix/store/i25c5r8p2yij9rznyiwi7jxg6pf95kdz-openssl-1.1.1t.drv                         
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/i25c5r8p2yij9rznyiwi7jxg6pf95kdz-openssl-1.1.1t.drv!*'
'/nix/store/q3gabkg4a2w4rqd78x4wk75kkp9q859w-nixos-system-Thorkell-23.11pre488518.794a24afefd' does not depend on '/nix/store/i25c5r8p2yij9rznyiwi7jxg6pf95kdz-openssl-1.1.1t.drv'
```
