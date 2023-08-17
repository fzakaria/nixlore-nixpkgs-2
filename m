From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Thu, 17 Aug 2023 00:02:10 +0000
Message-ID: <234318.c1681415482@nixpkgs.nixlore.dev>
In-Reply-To: <234318@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#issuecomment-1681415482
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is not merged yet, could you consider adding `withBrowserJob` or similar flag to options ?
Since 2.28 (current version in nixpkgs) `urlwatch` uses `playwright` instead of `pyppeteer` for browser jobs:
https://github.com/thp/urlwatch/pull/761

I am currently using overlay that appears to work (returns result from job):
```nix
(final: prev: {
    urlwatch = prev.urlwatch.overrideAttrs (old: {
        propagatedBuildInputs = old.propagatedBuildInputs ++ [
            pkgs.python3Packages.playwright
        ];
        preFixup = ''
            makeWrapperArgs+=(
                --set-default PLAYWRIGHT_BROWSERS_PATH "${pkgs.playwright-driver.browsers}"
            )
        '';
    });
})
```

Minimal `urls.yaml` to test:
```yaml
name: "test"
navigate: "https://example.org"
```

Without overlay running `urlwatch` with this job results in:
```plain
===========================================================================
01. ERROR: test
===========================================================================

---------------------------------------------------------------------------
ERROR: test ( https://example.org )
---------------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/pn4hn0bpd8rz88vzqb962d9hmkbv83qc-urlwatch-2.28/lib/python3.10/site-packages/urlwatch/handler.py", line 113, in process
    data = self.job.retrieve(self)
  File "/nix/store/pn4hn0bpd8rz88vzqb962d9hmkbv83qc-urlwatch-2.28/lib/python3.10/site-packages/urlwatch/jobs.py", line 420, in retrieve
    from playwright.sync_api import sync_playwright
ModuleNotFoundError: No module named 'playwright'
---------------------------------------------------------------------------
```
