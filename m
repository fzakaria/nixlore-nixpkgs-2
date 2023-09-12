From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Tue, 12 Sep 2023 18:17:19 +0000
Message-ID: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filing this issue to track [CVE-2023-4863](https://chromereleases.googleblog.com/2023/09/stable-channel-update-for-desktop_11.html) related actions in nixpkgs. Feel free to send questions my way and/or contribute via comments in this issue!

## What's CVE-2023-4863

A buffer overflow in `libwebp` which allows a malicious actor to potentially get code execution in software that displays a specially crafted image file. This impacts pretty much all web browsers, as well as other software which might process or display untrusted images (image editing software, email clients, chat clients, social media clients, etc.). Chrome has rated this vulnerability as **critical severity** and has indicated that they have evidence some actors are already exploiting it in the wild.

This vulnerability was very shortly referred to as CVE-2023-5129, but that second CVE for the same vulnerability has since been withdrawn.

## Current status

Firefox and Chromium are not vulnerable anymore as of 2023-09-16 in `unstable` and `23.05`. Direct dependents of the system `libwebp` are also not vulnerable anymore. Some applications bundle their own version of libwebp instead of using the system version (including some other web browsers in nixpkgs: Brave, Tor Browser, etc.). Each of these need to be updated separately by nixpkgs maintainers. See below for a list of all the known applications that need an update and their status.

## How to help

- Review/merge any nixpkgs PR that you see pending in the task list below.
- Help figure out a course of action for [yet untriaged packages](https://docs.google.com/spreadsheets/d/1IiTQDwAM1oU3V8Td3qZytIUsPNYo_34r6Y18fLVzkUM/edit#gid=0). Report your findings and suggested course of action in a comment here, and I'll update the sheet and the task list below.
- If you have an idea of how to fix/address the vulnerability in any of the packages listed in the task list below, don't hesitate to post a comment here and send pull requests! Feel free to cc me on PRs so I can make sure they're tracked and they don't get lost.

## Task list

- [x] libwebp is updated in staging-next (unstable: https://github.com/NixOS/nixpkgs/pull/254775, 23.05: https://github.com/NixOS/nixpkgs/pull/254789)
  - [x] This will make it to master via https://github.com/NixOS/nixpkgs/pull/253854 - @vcunat said likely this weekend.
  - [x] We need to merge staging-23.05 to release-23.05.  That should also finish this week: https://github.com/NixOS/nixpkgs/pull/254997
- [x] electron is also vulnerable. Upstream is making new releases on all their supported branches to include the patch.
  - [x] electron 26 bumped in master (#254816).
  - [x] electron 25 bumped in master (#255069).
  - [x] electron 24 bumped in master (#255069).
  - [x] electron 22 bumped in master (#255069).
  - [x] electron 26 bumped in 23.05 (#254819).
  - [x] electron 25 bumped in 23.05 (#255072).
  - [x] electron 24 bumped in 23.05 (#255072).
  - [x] electron 22 bumped in 23.05 (#255072).
- [ ] We should figure out what else might be vendoring libwebp. Not sure if there's tooling for this? List of derivations to investigate further and possibly patch:
  - [List of stuff found to vendor libwebp + triaging status](https://docs.google.com/spreadsheets/d/1IiTQDwAM1oU3V8Td3qZytIUsPNYo_34r6Y18fLVzkUM/edit#gid=0)
  - [x] High risk stuff (mail clients, IM clients, web browsers)
    - [x] armcord
    - [x] caprine-bin (#257372, #257472)
    - [x] discord (#256943, #256994)
      - [x] Darwin version: #257496 / #257716
    - [x] fluffychat (https://github.com/NixOS/nixpkgs/pull/257166)
    - [x] gitter (#255784, #255786)
    - [x] mailspring
    - [x] mattermost-desktop (#257162 / #257243)
    - [x] mautrix-whatsapp (#256178 / 23.05 #256209)
    - [x] microsoft-edge (#256223 / #256595)
    - [x] mullvad-browser (#255078 / #255106)
    - [x] palemoon-bin (#257126, #257614)
    - [x] rocketchat-desktop (#255910 / #257128)
    - [x] signal-desktop (#255129, #255139)
    - [x] signal-desktop-beta (#256435 / #257169)
    - [x] slack (#257135 / #257149)
    - [x] threema-desktop (embedded electron not used)
    - [x] tor-browser-bundle-bin (#255076 / #255105)
    - [x] tutanota-desktop (#255335 / #255888)
  - [ ] Libs that other stuff might depend on
    - [x] flutter
    - [x] libcef (#256001 / #256003)
    - [x] opencv (#256444 / #257726)
    - [x] qt5.qtimageformats (https://github.com/NixOS/nixpkgs/pull/255044 / https://github.com/NixOS/nixpkgs/pull/255432)
    - [ ] qtwebengine (darwin only, maybe?)
    - [x] smooth (#255994 / #256182)
  - [x] darktable (https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1717129891)
  - [x] golden-cheetah-bin: ships a vulnerable prebuilt libwebp (cc: @gador @adamcstephens)
    https://github.com/NixOS/nixpkgs/pull/255339
    https://github.com/NixOS/nixpkgs/pull/258357
  - [ ] koreader: ships a vulnerable prebuilt libwebp (cc: @contrun @neonfuz)
  - [x] libreoffice (https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1717798614)
  - [ ] localsend: ships a vulnerable prebuilt libwebp (cc: @sikmir)
  - [ ] obs-studio (https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1719795560)
  - [ ] rigsofrods-bin (ships a vulnerable prebuilt libwebp (cc: @wegank))
  - [x] Anything Rust that depends (transitively or not) on libwebp-sys2 < v0.1.8
    - libwebp-sys2 might silently decide to build its vendored version, if it can't find system libwebp or if the `static` crate feature is enabled.
    - [x] gst_all_1.gst-plugins-rs (https://github.com/NixOS/nixpkgs/pull/254915)
    - [x] catppuccin-catwalk (https://github.com/NixOS/nixpkgs/pull/254911)
  - [x] Anything Rust that depends (transitively or not) on libwebp-sys < v0.9.3
    - Linking against system webp is intentionally not supported: https://github.com/NoXF/libwebp-sys/issues/17
    - [x] oculante #255247
  - [ ] .NET software that uses SkiaSharp. Upstream has yet to release a fixed version. (https://github.com/mono/SkiaSharp/issues/2608)
    - [ ] avalonia-ilspy
    - [ ] BeatSaberModManager
    - [ ] denaro
    - [ ] galaxy-buds-client
    - [ ] jellyfin
    - [ ] mission-planner
    - [ ] mqttmultimeter
    - [ ] opentracker
    - [ ] openutau
    - [ ] ryujinx
    - [ ] scarab
    - [ ] wasabiwallet
  - [ ] Go software linking with https://github.com/chai2010/webp (https://github.com/chai2010/webp/issues/61, https://github.com/bep/gowebp/issues/7) - broken down per vulnerable lib
    - [ ] https://github.com/chai2010/webp (unmaintained, likely never getting patched - action should be getting upstream to migrate away)
      - [x] hydron (#255959 / #256181)
      - [x] mautrix-whatsapp (https://github.com/mautrix/whatsapp/issues/650)
    - [ ] https://github.com/bep/gowebp (https://github.com/bep/gowebp/issues/7)
      - [ ] hugo
  - [ ] Godot related derivations: these should be unvendored (capability already exists in the build system).
    - [ ] godot_4
    - [ ] godot3
    - [ ] godot3-server
    - [ ] godot3-headless
    - [ ] godot3-export-templates
    - Built using Godot
      - [ ] lorien
      - [ ] oh-my-git
  - [ ] Electron apps where we ship upstream binaries instead of using nixpkgs electron
    - Best course of action: upstream should update to electron >= 26.2.1, >= 25.8.1, >= 24.8.3, or >= 22.3.24 and tag a new release
    - [ ] atom
    - [ ] hakuneko
    - [ ] hyper
    - [ ] indigenous-desktop
    - [ ] joplin-desktop
    - [ ] keeweb (unmaintained, mark as insecure?)
    - [ ] keybase-gui
    - [ ] insomnia
    - [ ] mullvad-vpn
    - [ ] simplenote

## Notes

- For derivations that vendor a vulnerable libwebp, priority list of preferred action to take:
  - De-vendor libwebp and use the version from nixpkgs. (Difficult/impossible for binary provenance derivations.)
  - Update to a new version from upstream that has a more recent libwebp patched for the vulnerability (TODO: how to check?)
  - Mark as `knownVulnerable` at some point if upstream can't be convinced to make a new release.
- List of all software in nixpkgs known to contain libwebp: https://gist.github.com/delroth/a49ce318c4a2c28ec3d7c8bc4adb9b61

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254798
