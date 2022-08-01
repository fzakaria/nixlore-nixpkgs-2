From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: 0.16.0 -> 0.16.0.post0
Date: Mon, 01 Aug 2022 06:16:02 +0000
Message-ID: <182781.r1056786637@nixpkgs.nixlore.dev>
In-Reply-To: <182781@nixpkgs.nixlore.dev>
References: <182781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182781#pullrequestreview-1056786637
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built failing due to failing built of python3*Packages.nbclassic. need to fix this first @elohmeier

Result of `nixpkgs-review pr 182781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- manim
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/frido/.cache/nixpkgs-review/pr-182781/build.nix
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
error: 1 dependencies of derivation '/nix/store/vs96bkvnplq0sqpcw4vlka02d8nxqkw8-manim-0.16.0.post0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/msp9hrbwd65qgfs6wrwbf2sh050yzb8g-review-shell.drv' failed to build
```
