From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cloup: 0.15.1 -> 1.0.0
Date: Mon, 01 Aug 2022 06:22:15 +0000
Message-ID: <184124.r1056791396@nixpkgs.nixlore.dev>
In-Reply-To: <184124@nixpkgs.nixlore.dev>
References: <184124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184124#pullrequestreview-1056791396
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependency manim failing to built due to failing`python3*Packages.nbclassic`. already did ping @elohmeier on this.

Result of `nixpkgs-review pr 184124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- manim

  2 packages built:

- python310Packages.cloup
- python39Packages.cloup
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/frido/.cache/nixpkgs-review/pr-184124-3/build.nix
error: builder for '/nix/store/zwyaxa6yywj1yh6v0511gfcqn7abphvc-python3.10-nbclassic-0.4.3.drv' failed with exit code 1;
       last 10 log lines:
       > running bdist_wheel
       > running jsversion
       > running js
       > running jsdeps
       > npm unavailable
       > > bower install --allow-root --config.interactive=false
       > Failed to run bower: [Errno 2] No such file or directory: 'bower'
       > You can install js dependencies with `npm install`
       > rebuilding js and css failed. The following required files are missing: ['nbclassic/static/components', 'nbclassic/static/notebook/js/main.min.js', 'nbclassic/static/tree/js/main.min.js', 'nbclassic/static/edit/js/main.min.js', 'nbclassic/static/terminal/js/main.min.js', 'nbclassic/static/auth/js/main.min.js', 'nbclassic/static/style/ipython.min.css', 'nbclassic/static/style/style.min.css']
       > error: [Errno 2] No such file or directory: 'bower'
       For full logs, run 'nix log /nix/store/zwyaxa6yywj1yh6v0511gfcqn7abphvc-python3.10-nbclassic-0.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/8r60zb3fpglm1lv05q1x203v0jbv8m6n-python3.10-jupyterlab-3.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jy86wd1fmgj6yvb46ixxipbgzxms7f53-manim-0.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/59npn0x1530dpw0hf0bkqaj7232crgk9-review-shell.drv' failed to build
```
