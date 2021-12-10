From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vega-lite cli tools not working
Date: Fri, 10 Dec 2021 11:54:29 +0000
Message-ID: <128745.c990909425@nixpkgs.nixlore.dev>
In-Reply-To: <128745@nixpkgs.nixlore.dev>
References: <128745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128745#issuecomment-990909425
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lammermann @SuperSandro2000 . I am still running into exactly this bug. I wonder if there is am small typo in the fix? I had to make a tiny change to make it work, replacing `$(dep)` with `''${dep##*/}` to get the directory name from the absolute path:

```
            (nodePackages.vega-lite.override {
                postInstall = ''
                    cd node_modules
                    for dep in ${nodePackages.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
                      if [[ ! -d ''${dep##*/} ]]; then
                        ln -s "${nodePackages.vega-cli}/lib/node_modules/vega-cli/node_modules/''${dep##*/}"
                      fi
                    done
                  '';})
```

Not sure if that's the canonical solution though, and also it's weird that the test didn't detect it.
