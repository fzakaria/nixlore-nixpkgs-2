From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Tue, 14 Feb 2023 16:13:21 +0000
Message-ID: <214939.c1430003943@nixpkgs.nixlore.dev>
In-Reply-To: <214939@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1430003943
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using this, I get errors for webkit:
```
browserType.launch: Executable doesn't exist at /nix/store/dfvwk203vzygp2434xgb73hmb5cbh784-playwright-browsers/webkit-1767/pw_run.sh
╔═════════════════════════════════════════════════════════════════════════╗
║ Looks like Playwright Test or Playwright was just installed or updated. ║
║ Please run the following command to download new browsers:              ║
║                                                                         ║
║     npx playwright install                                              ║
║                                                                         ║
║ <3 Playwright Team                                                      ║
╚═════════════════════════════════════════════════════════════════════════╝
```
And firefox:
```
browserType.launch: Browser.enable): Browser closed.
==================== Browser output: ====================
<launching> /nix/store/dfvwk203vzygp2434xgb73hmb5cbh784-playwright-browsers/firefox-1372/firefox/firefox -no-remote -headless -profile /tmp/playwright_firefoxdev_profile-BSFxS2 -juggler-pipe -silent
<launched> pid=308691
[pid=308691][err] *** You are running in headless mode.
[pid=308691][out] [GFX1-]: glxtest: libEGL no display
[pid=308691][out] [GFX1-]: glxtest: No visuals found
[pid=308691][out] [GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor
[pid=308691][out] [GFX1-]: PCI candidate 0x8086/0x9bc4
[pid=308691][out] [GFX1-]: PCI candidate 0x10de/0x1f95
[pid=308691] <process did exit: exitCode=0, signal=null>
[pid=308691] starting temporary directories cleanup
=========================== logs ===========================
<launching> /nix/store/dfvwk203vzygp2434xgb73hmb5cbh784-playwright-browsers/firefox-1372/firefox/firefox -no-remote -headless -profile /tmp/playwright_firefoxdev_profile-BSFxS2 -juggler-pipe -silent
<launched> pid=308691
[pid=308691][err] *** You are running in headless mode.
[pid=308691][out] [GFX1-]: glxtest: libEGL no display
[pid=308691][out] [GFX1-]: glxtest: No visuals found
[pid=308691][out] [GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor
[pid=308691][out] [GFX1-]: PCI candidate 0x8086/0x9bc4
[pid=308691][out] [GFX1-]: PCI candidate 0x10de/0x1f95
[pid=308691] <process did exit: exitCode=0, signal=null>
[pid=308691] starting temporary directories cleanup
============================================================
```
Tested with `pnpm create playwright` and setting `PLAYWRIGHT_BROWSERS_PATH = pkgs.playwright.browsers;`
