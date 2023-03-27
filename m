From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: playwright test
Date: Mon, 27 Mar 2023 11:44:01 +0000
Message-ID: <217693.c1484995630@nixpkgs.nixlore.dev>
In-Reply-To: <217693@nixpkgs.nixlore.dev>
References: <217693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217693#issuecomment-1484995630
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some notes to myself as:
- I had read on this tracker something about PLAYWRIGHT_BROWSERS_VERSION but it doesn't seem to be a thing.
- the browser version seems to be hardcoded in playwright-test so when you set `wrapProgram $out/bin/playwright  --set-default PLAYWRIGHT_BROWSERS_PATH "${pkgs.playwright.browsers}" ` you need to make sure that your playwright version matches the driver version of your nixpkgs (e.g., `driverVersion` in pkgs/development/python-modules/playwright/default.nix). node2nix was ignoring my constraint: ` "dependencies": {     "@playwright/test": "^1.27.1",   },` but `  "dependencies": {     "@playwright/test": "1.27.1",   },` correctly pinned it.
