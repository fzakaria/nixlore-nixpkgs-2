From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-test: init at 1.31.1
Date: Fri, 28 Apr 2023 15:04:32 +0000
Message-ID: <227071.c1527705920@nixpkgs.nixlore.dev>
In-Reply-To: <227071@nixpkgs.nixlore.dev>
References: <227071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227071#issuecomment-1527705920
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NODE_PATH is `NODE_PATH=/nix/store/njh6p007ymbmcgas5l7sqqxfmm394zx1-nodejs-18.15.0/lib/node_modules`.
Setting it to an empty string didn't help. 🤔

Only when I was manually removing `node_modules/@playwright/` (note that it will be installed again by `npm install`) I managed to use the test **successfully in Chromium!**

But not in Firefox, there I got:

    browserType.launch: Executable doesn't exist at /nix/store/dkpc25ivrhx19d5v9px74qnsafn65hlr-playwright-browsers-chromium/firefox-1378/firefox/firefox

I don't know where it gets the path from, `/nix/store/dkpc25ivrhx19d5v9px74qnsafn65hlr-playwright-browsers-chromium` is the path for the chromium browser. **Any chance to make it work in firefox too?**

My shell.nix is:
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    buildInputs = [
      pkgs.nodejs-18_x
      pkgs.playwright
    ];

    PLAYWRIGHT_BROWSERS_PATH="${pkgs.playwright-driver.browsers}";
  }
```
env said:
`PLAYWRIGHT_BROWSERS_PATH=/nix/store/dkpc25ivrhx19d5v9px74qnsafn65hlr-playwright-browsers-chromium`

And **is there a chance to make it work inside VS-Code with the Playwright extension** (where you are supposed to do the actual development of the tests)?
