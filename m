From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ```flutter build ios``` fails
Date: Fri, 14 Jul 2023 10:52:31 +0000
Message-ID: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building the IOS application fails. The ```Flutter.xcframework``` seems to be missing from the Nix generated ```$FLUTTER_ROOT/bin/cache``` folder. The following error is reported:
```console
Building no.name.test.iosM1 for device (ios-release)...
Automatically signing iOS for device deployment using specified development team in Xcode project: ...
Running Xcode build...                                                  
Xcode build done.                                            5.3s
Failed to build iOS app
Error (Xcode): Target release_unpack_ios failed: Exception: No xcframework found at
/nix/store/n6z626cj8whksf3v62yqay30bljxx50d-flutter-cache-dir/artifacts/engine/ios-release/Flutter.xcframework. Try running "flutter precache --ios".
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ```nix shell nixpkgs#flutter -c flutter create --org no.name.test ios_m1 --platform=ios```
2. ```cd ios_m1```
3. ```nix shell nixpkgs#flutter -c flutter build ios```
4. Select a development team
5. ```nix shell nixpkgs#flutter -c flutter build ios```

### Notify maintainers

@devholic 
@babariviere 
@ericdallo 
@FlafyDev 
@gilice 
@hacker1024

### Metadata

```console
- system: `"aarch64-darwin"`
- host os: `Darwin 22.5.0, macOS 13.4.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.16.1`
- channels(root): `"nixpkgs"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243448
