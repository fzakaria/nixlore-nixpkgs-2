From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix clangd wrapper
Date: Fri, 23 Apr 2021 09:23:42 +0000
Message-ID: <120229.c825527161@nixpkgs.nixlore.dev>
In-Reply-To: <120229@nixpkgs.nixlore.dev>
References: <120229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120229#issuecomment-825527161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly looks like an improvement,  but what about a solution like this?
```bash
#!/usr/bin/env bash
set -euo pipefail

CPATH=
in_search_path=0


if "$NIX_CC/bin/cpp" --version >/dev/null; then
    cpp="$NIX_CC/bin/cpp"
elif command cpp --version &>/dev/null; then
    cpp=$(command -v cpp)
else
    cpp="@cpp@"
fi
IFS=$'\n'
for line in $(env - "$cpp" -v /dev/null -o /dev/null 2>&1); do
    if [[ $in_search_path == 1 ]]; then
        if [[ $line == "End of search list." ]]; then
            break
        fi
        CPATH=${CPATH}${CPATH:+':'}"${line:1}"
    fi
    if [[ $line == "#include <...> search starts here:" ]]; then
        in_search_path=1
    fi
done

echo $CPATH
```
The advantage here is that the compiler from the current environment is used rather what was used at compile time.
This should even work with compilers not coming from nixpkgs...
