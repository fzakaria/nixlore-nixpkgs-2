From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 15 Oct 2024 07:12:03 +0000
Message-ID: <229475.c2413074752@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-2413074752
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a script to allow one to quickly assess where "Not checked" entries should go. It's a bit hacky, but it seems to work pretty well:

```sh
#!/usr/bin/env sh

while IFS= read -r line; do
    src="$(sudo "$(which nix-build)" --quiet -A "nodePackages.$line".src 2>/dev/null || echo /dev/null)"

    if [ -d "$src" ]; then
        if find "$src" -name "package-lock.json" -print -quit | grep -q .; then
            echo "package-lock.json: $line"
        elif find "$src" -name "yarn.lock" -print -quit | grep -q .; then
            echo "yarn.lock: $line"
        elif find "$src" -name "pnpm-lock.yaml" -print -quit | grep -q .; then
            echo "pnpm-lock.yaml: $line"
        else
            echo "unrepackagable: $line"
        fi
    else
        echo "skipped: $line"
    fi
done
```
(Feed it a newline-delimited list without leading whitespace.)

Caveat: It doesn't search tarballs.
