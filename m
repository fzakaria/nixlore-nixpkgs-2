From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Tue, 29 Nov 2022 02:27:12 +0000
Message-ID: <201574.c1329993078@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1329993078
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what exactly is the benefit of a source build?
flutter is a giant project and takes forever to build

The Flutter SDK fetches many executable components from Google's servers at runtime. These all have FHS dependencies.

By building the Flutter SDK manually, we can make sure everything is linked to Nix store libraries and is available offline.

Other alternatives would be to do one of the following:

- Patch the Flutter SDK to patch executables with `patchelf` after downloading them (this can be patched without building as this is done entirely in JIT-compiled Dart part of the SDK)
- Download every runtime component and patch it when building the derivation

The former seems tricky to implement, and the latter requires somehow curating a list of all external components. I don't think these are enumerated in any one place.

A FHS user environment is sub-optimal, because parts of the Flutter engine are copied into apps built with Flutter. This would mean that all packaged Flutter apps would have to be patched with `patchelf`, even if they're built from source, which really should not be necessary.
