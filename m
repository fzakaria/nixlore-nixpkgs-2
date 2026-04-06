From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Mon, 06 Apr 2026 23:28:58 +0000
Message-ID: <208951.c4195559375@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-4195559375
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this today with `fish`, not git
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------
Process:             fish [6929]
Path:                /Volumes/VOLUME/*/fish
Identifier:          fish
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Unspecified
Parent Process:      zsh [6893]
Coalition:           net.kovidgoyal.kitty [833]
Responsible Process: .kitty-wrapped [1342]
User ID:             502

Date/Time:           2026-04-06 16:48:59.0793 -0500
Launch Time:         2026-04-06 16:48:59.0701 -0500
Hardware Model:      Mac16,7
OS Version:          macOS 26.4 (25E246)
Release Type:        User

System Integrity Protection: enabled

Triggered by Thread: 0  main, Dispatch Queue: com.apple.main-thread

Exception Type:    EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Exception Subtype: UNKNOWN_0x32 at 0x0000000100fdc9bd
Exception Codes:   0x0000000000000032, 0x0000000100fdc9bd

Termination Reason:  Namespace CODESIGNING, Code 2, Invalid Page
```

After reading all the comments I thought it'd be valuable to share that this died for me. 

I tried deleting the store path and used `nix store repair` to bring it back. 

Ill check all the `codesign --verify --verbose` tomorrow, but I did run this:

```
❯ codesign -dvvvv $(which fish)
Executable=/nix/store/gngn7y9mn510mf1hkmr0l69qbpvxfbfh-fish-4.2.1/bin/fish
Identifier=fish
Format=Mach-O thin (arm64)
CodeDirectory v=20400 size=80936 flags=0x20002(adhoc,linker-signed) hashes=2526+0 location=embedded
VersionPlatform=1
VersionMin=917504
VersionSDK=918528
Hash type=sha256 size=32
CandidateCDHash sha256=a8fa3f0041c1005a7a39aaddca6c4a86c86a681d
CandidateCDHashFull sha256=a8fa3f0041c1005a7a39aaddca6c4a86c86a681d47a1951e087575219f9ed560
Hash choices=sha256
CMSDigest=a8fa3f0041c1005a7a39aaddca6c4a86c86a681d47a1951e087575219f9ed560
CMSDigestType=2
Executable Segment base=0
Executable Segment limit=8896512
Executable Segment flags=0x1
Page size=4096
CDHash=a8fa3f0041c1005a7a39aaddca6c4a86c86a681d
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements=none
```

Unfortunately I'm not a mac anything, but it says "signature=adhoc" so I assume that means it's okay?
