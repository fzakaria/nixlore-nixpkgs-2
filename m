From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 16:41:29 +0000
Message-ID: <172150.c1121332162@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1121332162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

list of files https://gist.github.com/Artturin/881cf43acb4cf9204357401e7346f17e

created with
```bash
#!/usr/bin/env bash
set -euxo pipefail

# before running get the index cache from https://github.com/Mic92/nix-index-database

tmp=$(mktemp -d)
echo $tmp
cd $tmp

nix-locate ".pc" --whole-name | awk '{print $4}' > pcfiles

split pcfiles

for f in xa*; do
    echo "running on files from $f"
    xargs -d '\n' -a "$f" nix build --no-link
    xargs -d '\n' -a "$f" rg --files-with-matches '}//nix' >> files-with-problems
done
```
