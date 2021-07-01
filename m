From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Thu, 01 Jul 2021 09:15:49 +0000
Message-ID: <124907.c872075586@nixpkgs.nixlore.dev>
In-Reply-To: <124907@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#issuecomment-872075586
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, why did you close the PR? I'd really like to have this working soon :) To document which exactly goes wrong, here is what I did:

1. exited all remaining element processes
2. run `nix run 'github:petabyteboy/nixpkgs?ref=feature/seshat2#element-desktop'`
3. In the settings, I see this:
![image](https://user-images.githubusercontent.com/20400405/124096050-851b4200-da5a-11eb-853a-580bacf099bc.png)
4. It looks like there is nothing obviously wrong but some language stuff in the output of the terminal:

Output of Element when launched
```
/home/wucke13/.config/Element exists: no
/home/wucke13/.config/Riot exists: yes
Using legacy user data path: /home/wucke13/.config/Riot
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en-us
Fetching translation json for locale: en-us
Could not fetch translation json for locale: 'en-us' Error: Cannot find module './i18n/strings/en-us.json'
Require stack:
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/tray.js
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/electron-main.js
- /nix/store/nf30da68xp29rll1kccj3kbll5z8k3jr-electron-12.0.11/lib/electron/resources/default_app.asar/main.js
-
    at Module._resolveFilename (internal/modules/cjs/loader.js:887:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:261:1128)
    at Module._load (internal/modules/cjs/loader.js:732:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12684)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at AppLocalization.fetchTranslationJson (/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:83:20)
    at /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:102:39
    at Array.forEach (<anonymous>)
    at AppLocalization.setAppLocale (/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:101:17) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js',
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/tray.js',
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/electron-main.js',
    '/nix/store/nf30da68xp29rll1kccj3kbll5z8k3jr-electron-12.0.11/lib/electron/resources/default_app.asar/main.js',
    undefined
  ]
}
Resetting the UI components after locale change
Resetting the UI components after locale change
Changing application language to en-us
Fetching translation json for locale: en-us
Could not fetch translation json for locale: 'en-us' Error: Cannot find module './i18n/strings/en-us.json'
Require stack:
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/tray.js
- /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/electron-main.js
- /nix/store/nf30da68xp29rll1kccj3kbll5z8k3jr-electron-12.0.11/lib/electron/resources/default_app.asar/main.js
-
    at Module._resolveFilename (internal/modules/cjs/loader.js:887:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:261:1128)
    at Module._load (internal/modules/cjs/loader.js:732:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12684)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at AppLocalization.fetchTranslationJson (/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:83:20)
    at /nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:102:39
    at Array.forEach (<anonymous>)
    at AppLocalization.setAppLocale (/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js:101:17) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/language-helper.js',
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/tray.js',
    '/nix/store/sznd4g1rqqvclvmvl7c613ha9g4rviq9-element-desktop-1.7.30/share/element/electron/src/electron-main.js',
    '/nix/store/nf30da68xp29rll1kccj3kbll5z8k3jr-electron-12.0.11/lib/electron/resources/default_app.asar/main.js',
    undefined
  ]
}
Resetting the UI components after locale change
```
5. When I click through the `Reset` Dialog, I'll end up with a spinner:
![image](https://user-images.githubusercontent.com/20400405/124096769-2f936500-da5b-11eb-80fd-64363774656f.png)
6. Despite the spinner, the database `$XDG_CONFIG_HOME/Riot/EventStore/events.db` (which AFAIU holds the data for the search) was created but is not growing in size, to be specific, it's size is 0.
7. The normal electron process for element has no considerable cpu load, while the renderer process is about 2% load. From this I would infer that no hefty, lengthy, compute heavy decrypting of my chat's is running in background, thus I expect the spinner to be just a UI gimmick?
8. Now when I start a completely fresh login, so remove the remainings of Riot/Element in `$XDG_CONFIG_HOME` and login again, I find this in the settings:
![image](https://user-images.githubusercontent.com/20400405/124098203-a1b87980-da5c-11eb-9a94-a470e78ef2d5.png)
9. If I again click on `Reset`, I get the spinner again. However, if I now close the settings and reopen the settings, something has changed:
![image](https://user-images.githubusercontent.com/20400405/124098418-d2001800-da5c-11eb-8b7b-1c103d6d899a.png)
10. If I now press Enable, I get the spinner again, no significant CPU load. If I reopen the settings menu, the spinner is gone and I can again click on `Enable` for the search cache, again yielding back my old friend, the spinner. At least no more complaint about SQLite.

So, this is where I'm now. I hope this lengthy comment serves well to document what exactly I did and how the "It does not work" manifest.
