From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wineStable: 5.0.0 -> 5.0.2, wine{Unstable,Staging}: 5.16 -> 5.18, wine.vkd3d: 1.1 -> 1.2
Date: Mon, 28 Sep 2020 13:01:53 +0000
Message-ID: <98999.c699991715@nixpkgs.nixlore.dev>
In-Reply-To: <98999@nixpkgs.nixlore.dev>
References: <98999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98999#issuecomment-699991715
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm running `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` locally and I get a failed build for webkitgtk (which seems to be a dependency for lutris), but I don't see how this would have anything to do with my changes?
```
error: --- Error --- nix-daemon
builder for '/nix/store/cd9napir1g28rx44zimyxjwch6k52wca-webkitgtk-2.28.4.drv' failed with exit code 1; last 10 log lines:
  In file included from DerivedSources/WebCore/unified-sources/UnifiedSource-44a97133-1.cpp:4:
  ../Source/WebCore/crypto/SubtleCrypto.cpp: In member function 'void WebCore::SubtleCrypto::deriveKey(JSC::JSGlobalObject&, WebCore::SubtleCrypto::AlgorithmIdentifier&&, WebCore::CryptoKey&, WebCore::SubtleCrypto::AlgorithmIdentifier&&, bool, WTF::Vector<WebCore::CryptoKeyUsage>&&, WTF::Ref<WebCore::DeferredPromise>&&)':
  ../Source/WebCore/crypto/SubtleCrypto.cpp:769:6: internal compiler error: Segmentation fault
    769 | void SubtleCrypto::deriveKey(JSC::JSGlobalObject& state, AlgorithmIdentifier&& algorithmIdentifier, CryptoKey& baseKey, AlgorithmIdentifier&& derivedKeyType, bool extractable, Vector<CryptoKeyUsage>&& keyUsages, Ref<DeferredPromise>&& promise)
        |      ^~~~~~~~~~~~
  Please submit a full bug report,
  with preprocessed source if appropriate.
  See <https://gcc.gnu.org/bugs/> for instructions.
  [3747/4503] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource-2f84417a-12.cpp.o
  ninja: build stopped: subcommand failed.
```
Similarly
```
error: --- Error --- nix-daemon
builder for '/nix/store/mrdiyznpbsnxwypwrlxw54rk5aqasxv4-vstsdk368_08_11_2017_build_121.zip.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.
  Please go to http://www.steinberg.net/en/company/developers.html to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 vstsdk368_08_11_2017_build_121.zip
  or
    nix-prefetch-url --type sha256 file:///path/to/vstsdk368_08_11_2017_build_121.zip
  
  ***
```
Final result, because of the errors shown above:
```
4 package failed to build:
airwave lutris lutris-free lutris-unwrapped

16 package built:
pipelight playonlinux protontricks wine wineStaging wineMinimal wineStable winePackages.fonts winePackages.staging wineUnstable wineWowPackages.base wineWowPackages.full wineWowPackages.minimal wineWowPackages.staging wineWowPackages.unstable winetricks
```
