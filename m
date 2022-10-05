From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Wed, 05 Oct 2022 23:37:20 +0000
Message-ID: <164630.c1269108622@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1269108622
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enableSeparateDataOutput is not seeming to solve the closure size issue in my case, where I am also not even using the Paths_* modules (note that I have remove-references-to in place, and forgot to turn it off, but the references were there in the first place):

It's notable that warp-3.3.21-data has nothing in it, so I'm really not sure what's going on there.

```
 » strings result/bin/slacklinker | grep '/nix/store'
/nix/store/swwsjflmdpg5500xgcszkixsc3kc847q-slacklinker-0.0.0/etc
/nix/store/swwsjflmdpg5500xgcszkixsc3kc847q-slacklinker-0.0.0/libexec/aarch64-osx-ghc-9.2.4/slacklinker-0.0.0
/nix/store/zc4l6a1qql49qylzxa6hfdl5nyya7j2x-slacklinker-0.0.0-data/share/ghc-9.2.4/aarch64-osx-ghc-9.2.4/slacklinker-0.0
.0
/nix/store/swwsjflmdpg5500xgcszkixsc3kc847q-slacklinker-0.0.0/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4
/nix/store/swwsjflmdpg5500xgcszkixsc3kc847q-slacklinker-0.0.0/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/slacklinker-0.0.0-2ts7
v7lYjTM1K3VbyyLQIs-slacklinker
/nix/store/swwsjflmdpg5500xgcszkixsc3kc847q-slacklinker-0.0.0/bin
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.21/etc
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.21/libexec/aarch64-osx-ghc-9.2.4/warp-3.3.21
/nix/store/770fab07qrnc41q7pmlv7dxw8v89c2jd-warp-3.3.21-data/share/ghc-9.2.4/aarch64-osx-ghc-9.2.4/warp-3.3.21
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.21/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.21/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/warp-3.3.21-KgMrgV3QBolBwpD4
ttB2Wl
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-warp-3.3.21/bin
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hs-opentelemetry-sdk-0.0.3.3/etc
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hs-opentelemetry-sdk-0.0.3.3/libexec/aarch64-osx-ghc-9.2.4/hs-opentelemetry-
sdk-0.0.3.3
/nix/store/y03j5mpyvmv7r7ylfh4zjpsz64i3bzff-hs-opentelemetry-sdk-0.0.3.3-data/share/ghc-9.2.4/aarch64-osx-ghc-9.2.4/hs-o
pentelemetry-sdk-0.0.3.3
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hs-opentelemetry-sdk-0.0.3.3/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hs-opentelemetry-sdk-0.0.3.3/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/hs-opentele
metry-sdk-0.0.3.3-4okP8RUIhRPJ82kxo9f3AG
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hs-opentelemetry-sdk-0.0.3.3/bin

```
