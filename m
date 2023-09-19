From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Tue, 19 Sep 2023 20:30:37 +0000
Message-ID: <243448.c1726425247@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1726425247
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this on aarch64-darwin trying to build <https://github.com/CCExtractor/taskwarrior-flutter>

No luck manually setting the build cache:
```bash
export FLUTTER_CACHE_DIR=$(nix build --print-out-paths --no-link ~/git/nixpkgs#flutter)/bin/cache
```
When I run `flutter build ios` (or `pod install` directly), I still get:
```
/nix/store/g027qas0q79r3ha8hyrh2ml7d4acij1p-flutter-3.13.0-unwrapped/bin/cache/artifacts/engine/ios/Flutter.xcframework must exist. If you're running pod install manually, make sure "flutter precache --ios" is executed first
```
