From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 15 Oct 2021 00:57:01 +0000
Message-ID: <139887.c943875678@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#issuecomment-943875678
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merging without the update script 

```
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p nix-update yarn2nix

set -euo pipefail

dirname="$(dirname "$0")"

nix-update rstudio

rstudioVer="$(nix-build -A rstudio.version --no-out-link)"

packageJSON="https://raw.githubusercontent.com/rstudio/rstudio/${rstudioVer}/src/gwt/panmirror/src/editor/package.json"
yarnLock="https://raw.githubusercontent.com/rstudio/rstudio/${rstudioVer}/src/gwt/panmirror/src/editor/yarn.lock"

curl --silent "$packageJSON" -o $dirname/package.json
curl --silent "$yarnLock" -o $dirname/yarn.lock
yarn2nix --lockfile=$dirname/yarn.lock > $dirname/yarndeps.nix
```
