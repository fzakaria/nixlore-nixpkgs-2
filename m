From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Mon, 28 Sep 2020 14:32:51 +0000
Message-ID: <99004.rc495985629@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e6bc641ef45e@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e6bc641ef45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r495985629
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
> @@ -1,28 +1,27 @@
>  {

Could you add a script that generates this automatically? Here's a working example:

```bash
#!/usr/bin/env bash

# Script to generate package.json needed to create the build environment.

set -eu -o pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

SRC="$(nix-build -A iosevka.src --no-out-link ../../../..)"
JQ_BIN="$(nix-build -A jq --no-out-link ../../../..)/bin/jq"


main() {
    jq '{
            "name": "iosevka-build-deps",
            "version": .version,
            "scripts": { "build": .scripts.build },
            "dependencies": .dependencies
        }' \
        "$SRC/package.json" \
        > package.json
}

jq() {
    command "$JQ_BIN" "$@"
}

main
```
