From: "wbadart" <wbadart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-store --optimize` and `nixos-rebuild switch` fail with missing `mobile-broadband-provider-info`
Date: Fri, 07 Jan 2022 21:06:43 +0000
Message-ID: <153532.c1007740838@nixpkgs.nixlore.dev>
In-Reply-To: <153532@nixpkgs.nixlore.dev>
References: <153532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153532#issuecomment-1007740838
X-GitHub-Login: wbadart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
# nix-store --verify-path /nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805
path '/nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805' was modified! expected hash 'sha256:1w9k5nz7dl4zxbi9mciwhawyrpd39gli3agc4hwj2hrzjmmrryza', got 'sha256:18ixg1ggwlhb88h7bifvmchai9bk3xcbk4mr73jvxhh89r136zil'

# nix-store --repair-path /nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805
copying path '/nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805' from 'https://cache.nixos.org'...
```

Looks like that did the trick; `nixos-rebuild switch` succeeded after running the above. Thanks for the tip! I wonder how I got into that bad state in the first place...
