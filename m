From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carbon-now-cli: use buildNpmPackage
Date: Fri, 18 Aug 2023 12:24:13 +0000
Message-ID: <249877.c1683842242@nixpkgs.nixlore.dev>
In-Reply-To: <249877@nixpkgs.nixlore.dev>
References: <249877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249877#issuecomment-1683842242
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this build but looks like it depends on playwright and usually they require a specific version of the driver https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/driver.nix
I had started something to make it easier to override the browser version https://github.com/NixOS/nixpkgs/pull/249738 .
```
(ins)❌1 ❯ carbon-now  ~/config.cfg
(node:797994) ExperimentalWarning: Import assertions are not a stable feature of the JavaScript language. Avoid relying on their current behavior and syntax as those might change in a future version of Node.js.
(Use `node --trace-warnings ...` to show where the warning was created)
(node:797994) ExperimentalWarning: Importing JSON modules is an experimental feature and might change at any time

  Warning: Preset `latest-preset` doesn’t exist. Using default settings…
✔ Processing /home/teto/config.cfg
✔ Preparing connection
↓ Opening in browser
✖ browserType.launch: Executable doesn't exist at /home/teto/.cache/ms-playwright/chromium-1060/chrome-linux/chrome
  ╔═════════════════════════════════════════════════════════════════════════╗
  ║ Looks like Playwright Test or Playwright was just installed or updated. ║
  ║ Please run the following command to download new browsers:              ║
  ║                                                                         ║
  ║     npx playwright install                                              ║
  ║                                                                         ║
  ║ <3 Playwright Team                                                      ║
  ╚═════════════════════════════════════════════════════════════════════════╝
◼ Copying image to clipboard

  Error: Sending code to https://carbon.now.sh went wrong.

  This is mostly due to:

  · Nonsensical input like `--start 10 --end 2`
  · Carbon being down or taking too long to respond
  · Your internet connection not working or being too slow

  Additional info:

  browserType.launch: Executable doesn't exist at /home/teto/.cache/ms-playwright/chromium-1060/chrome-linux/chrome
╔═════════════════════════════════════════════════════════════════════════╗
║ Looks like Playwright Test or Playwright was just installed or updated. ║
║ Please run the following command to download new browsers:              ║
║                                                                         ║
║     npx playwright install                                              ║
║                                                                         ║
║ <3 Playwright Team                                                      ║
╚═════════════════════════════════════════════════════════════════════════╝
```
Fixing this might be too hard if you just want to convert to buildNpmPackage so we could merge as is and let the maintainer wrap the correct browser version ?
