From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stuntrally: Compilation fails with "reference to 'optional' is ambiguous"
Date: Tue, 31 May 2022 21:27:44 +0000
Message-ID: <175646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175646
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build stuntrally

### Build log (excerpt)
```
/build/source/source/vdrift/track.cpp:186:1: error: reference to 'optional' is ambiguous
  186 | optional <const BEZIER *> ROADSTRIP::FindBezierAtOffset(const BEZIER * bezier, int offset) const
      | ^~~~~~~~
In file included from include/boost/container_hash/hash.hpp:111,
                 from include/boost/functional/hash.hpp:6,
                 from include/boost/thread/detail/thread.hpp:41,
                 from include/boost/thread/thread_only.hpp:22,
                 from include/boost/thread/thread.hpp:12,
                 from /nix/store/8z6i68vm553b86gi1c6cnxnwfg0mfcj1-ogre-1.9.1/include/OGRE/Threading/OgreThreadHeadersBoost.h:50,
                 from /nix/store/8z6i68vm553b86gi1c6cnxnwfg0mfcj1-ogre-1.9.1/include/OGRE/Threading/OgreThreadHeaders.h:34,
                 from /nix/store/8z6i68vm553b86gi1c6cnxnwfg0mfcj1-ogre-1.9.1/include/OGRE/OgreLog.h:35,
                 from /nix/store/8z6i68vm553b86gi1c6cnxnwfg0mfcj1-ogre-1.9.1/include/OGRE/OgreLogManager.h:34,
                 from /build/source/source/vdrift/../ogre/common/Def_Str.h:5,
                 from /build/source/source/vdrift/configfile.h:8,
                 from /build/source/source/vdrift/track.cpp:5:
```
### Additional context

Fails at 99%

I'm guessing it has to do with the latest 2.6.1 release of stuntrally, but couldn't find the relevant PR

### Notify maintainers
@pSub

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka), 22.05pre368735.33772708c6d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175646
