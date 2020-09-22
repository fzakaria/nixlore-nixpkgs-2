From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Tue, 22 Sep 2020 09:30:23 +0000
Message-ID: <91250.rc492597531@nixpkgs.nixlore.dev>
In-Reply-To: <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev> <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#discussion_r492597531
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json b/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
> @@ -0,0 +1,24 @@
> +{

It would help to include a script (maybe `generate.sh`?)  that would generate this automatically. Here's an example:

```bash
#!/usr/bin/env bash

# Script to generate package.json needed to create the build environment.

set -eu -o pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

SRC="$(nix-build -A vscode-extensions.vadimcn.vscode-lldb.src.src --no-out-link ../../../..)"
VERSION="$(nix-instantiate --eval -A vscode-extensions.vadimcn.vscode-lldb.version ../../../.. | tr -d '"')"
JQ_BIN="$(nix-build -A jq --no-out-link ../../../..)/bin/jq"


main() {
    jq "{\"name\": \"vscode-lldb\", \"version\": \"$VERSION\", \"dependencies\": (.devDependencies + .dependencies)}" \
        "$SRC/package.json" \
        > build-deps/package.json
}

jq() {
    command "$JQ_BIN" "$@"
}

main
```
