From: "xyzeva" <xyzeva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Fri, 29 Sep 2023 14:47:42 +0000
Message-ID: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048
X-GitHub-Login: xyzeva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2023-5217 is a heap buffer overflow in libvpx's VP8 encoder, as many things such as electron and more are being tracked in this issue, so we can fix them in nixpkgs.

This vulnerability is yet to be rated, but we can assume (as its a heap buffer overflow), that it *might* be a big deal.
## Current status

We currently have patched the `libvpx` package with #257941, vendored dependencies are tracked below.

## How to help
  - Review/merge any nixpkgs PR that you see pending in the task list below.
  -  If you have an idea of how to fix/address the vulnerability in any of the packages listed in the task list below, don't hesitate to post a comment here and send pull requests! Feel free to cc me on PRs so I can make sure they're tracked and they don't get lost.

## Task list

- [X] libvpx is updated in master #257941
   -  [X] libvpx is updated in release-23.05 #257960
- [x] electron needs to be updated to 26.2.4 #258146
  - [x] backport fix to electron_25 (update to 25.8.4) #258146
  - [x] backport fix to electron_24 (update to 24.8.5) #258146
  - [x] backport fix to electron_22 (update to 22.3.25) #258146
- [ ] Vendoring
  - [ ] High risk stuff (mail clients, IM clients, web browsers)
      - [X] signal-desktop needs to be updated to 6.32 #258129 (backport #258229)
        - [X] signal-desktop-beta needs to be updated to 6.32
      - [x] rocketchat-desktop #259038
      - [x] armcord https://github.com/NixOS/nixpkgs/pull/258217
      - [x] indigenous-desktop (dropped)
      - [ ] mattermost-desktop 
      - [ ] threema-desktop
      - [ ] thedesk
      - [x] gitter
        https://github.com/NixOS/nixpkgs/pull/255784
        https://github.com/NixOS/nixpkgs/pull/255786
      - [x] aether (upstream hasnt had a commit since 2021, TODO mark/remove?) #258556 
      - [x] caprine-bin https://github.com/NixOS/nixpkgs/pull/260561
      - [ ] wire-desktop
      - [ ] keybase-gui
      - [x] mailspring https://github.com/NixOS/nixpkgs/pull/258217
      - [X] brave needs to be updated to 1.58.135 #258060 #258675
      - [X] tor-browser #258116 (backport #258137)
      - [X] microsoft-edge #258155
      - [X] mullvad-browser #258135 (backport #258138)
  - [ ] Other stuff
       - [x] octant-desktop #258061 (now [archived](https://github.com/vmware-archive/octant) removed
         - [x] mark known vulnerable on 23.05 https://github.com/NixOS/nixpkgs/pull/258448
       - [ ] figma-linux
       - [ ] insomnia
       - [x] freeswitch #259881
       - [x] losselesscut-bin
       - [ ] popcorntime
       - [x] snapmaker-luban #259111 
       - [ ] keeweb
       - [x] zotero https://github.com/NixOS/nixpkgs/pull/262808
       - [ ] polar-bookshelf (homepage link broken)
       - [x] join-desktop #259067
       - [x] passky-desktop #207730 
       - [ ] isabelle
       - [ ] onlyoffice
       - [x] jellyseer #259076 
       - [ ] yesplaymusic
       - [x] atom https://github.com/NixOS/nixpkgs/pull/258440
       - [x] pulsar #262376
       - [x] simplenote (no upstream commits since 2021, TODO mark/remove?) #259889
       - [x] joplin-desktop https://github.com/NixOS/nixpkgs/pull/258286
         - [ ] missing backport to release-23.05
       - [ ] cypress (upstream has had a fix but hasn't version bumped yet)
       - [ ] premid
       - [ ] tidal-hifi
       - [x] #314629
       - [ ] Jetbrains applications
          - [ ] mps
          - [x] pycharm-community https://github.com/NixOS/nixpkgs/pull/262418
          - [x] idea-community https://github.com/NixOS/nixpkgs/pull/260965
   - [ ] Libraries
      - [x] qtwebengine
      - [ ] libtoxcore
      - [ ] termcolor
      - [x] nwjs https://github.com/NixOS/nixpkgs/pull/262424
      - [ ] jetbrains-jdk-jcef
      - [X] libcef
      - [x] python310Packages.get-video-properties #257947
      
 This task list may or may not be complete, if you think we are missing something, please feel free to cc me! [Here](https://seashells.io/v/FyR2Jury) is the scan ran by @delroth for vulnerable dependencices

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258048
