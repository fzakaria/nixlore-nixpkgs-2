From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Wed, 04 Aug 2021 15:55:57 +0000
Message-ID: <132633.c892775658@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-892775658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend had us test this PR by running `nix run -f https://github.com/NixOS/nixpkgs/archive/refs/heads/backport-132601-to-release-21.05.tar.gz element-desktop` and then `element-desktop` in the shell, it did not give us encrypted modules and we got this terminal output:
```
Keytar isn't installed; secure key storage is disabled.
Seshat isn't installed, event indexing is disabled.
/home/fidgetcetera/.config/Element exists: yes
/home/fidgetcetera/.config/Riot exists: no
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en-us
Fetching translation json for locale: en-us
Could not fetch translation json for locale: 'en-us' Error: Cannot find module './i18n/strings/en-us.json'
Require stack:
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/tray.js
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/electron-main.js
- /nix/store/wilvggafnrqpqk66fzz9rff6qx3xri3h-electron-12.0.14/lib/electron/resources/default_app.asar/main.js
- 
    at Module._resolveFilename (internal/modules/cjs/loader.js:887:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:261:1128)
    at Module._load (internal/modules/cjs/loader.js:732:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at AppLocalization.fetchTranslationJson (/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:83:20)
    at /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:102:39
    at Array.forEach (<anonymous>)
    at AppLocalization.setAppLocale (/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:101:17) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js',
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/tray.js',
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/electron-main.js',
    '/nix/store/wilvggafnrqpqk66fzz9rff6qx3xri3h-electron-12.0.14/lib/electron/resources/default_app.asar/main.js',
    undefined
  ]
}
Resetting the UI components after locale change
Resetting the UI components after locale change
Changing application language to en-us
Fetching translation json for locale: en-us
Could not fetch translation json for locale: 'en-us' Error: Cannot find module './i18n/strings/en-us.json'
Require stack:
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/tray.js
- /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/electron-main.js
- /nix/store/wilvggafnrqpqk66fzz9rff6qx3xri3h-electron-12.0.14/lib/electron/resources/default_app.asar/main.js
- 
    at Module._resolveFilename (internal/modules/cjs/loader.js:887:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:261:1128)
    at Module._load (internal/modules/cjs/loader.js:732:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at AppLocalization.fetchTranslationJson (/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:83:20)
    at /nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:102:39
    at Array.forEach (<anonymous>)
    at AppLocalization.setAppLocale (/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js:101:17) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/language-helper.js',
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/tray.js',
    '/nix/store/zy8jv3r6jd3fm7gxhpnq0sf2qygcqm94-element-desktop-1.7.31/share/element/electron/src/electron-main.js',
    '/nix/store/wilvggafnrqpqk66fzz9rff6qx3xri3h-electron-12.0.14/lib/electron/resources/default_app.asar/main.js',
    undefined
  ]
}
Resetting the UI components after locale change
[140394:0804/115054.989250:ERROR:audio_rtp_receiver.cc(90)] AudioRtpReceiver::OnSetVolume: No audio channel exists.

```
