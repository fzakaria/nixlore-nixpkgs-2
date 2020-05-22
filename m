From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 81.0.4044.69 -> 83.0.4103.39
Date: Fri, 22 May 2020 21:02:23 +0000
Message-ID: <88602.r417181357@nixpkgs.nixlore.dev>
In-Reply-To: <88602@nixpkgs.nixlore.dev>
References: <88602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88602#pullrequestreview-417181357
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 88602` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:
- chromedriver

- selendroid

- selenium-server-standalone

### Smoke test

Smoke-tested as follows:
1. put the following into `./shell.nix`:
   ```nix
   let
     pkgs = import <nixpkgs> {};
     pypkgs = p: with p; [
       selenium
     ];
     py = pkgs.python3.withPackages pypkgs;
   in
   pkgs.mkShell {
     buildInputs = with pkgs; [
       py
       chromium
       chromedriver
     ];
   }
   ```
2. put the following into `./smoketest.py`:
   ```python
   from selenium import webdriver
   
   browser = webdriver.Chrome()
   browser.get('https://nixos.org')
   
   assert 'NixOS Linux' in browser.title
   browser.quit()
   ```
3. run
   ```bash
   nix-shell -I nixpkgs=~/dev/nixos/nixpkgs --run 'python smoketest.py'
   ```
   while 3960e06ea79e7b85bb21ca424545ef5c881a165d is checked out at `~/dev/nixos/nixpkgs`.

#### Observed
- [x] Chromium pops up and vanishes again
- [x] return code is `0`

Reviewed-by: das-g <das-g@users.noreply.github.com>
