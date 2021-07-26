From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 26 Jul 2021 02:27:13 +0000
Message-ID: <126141.c886324830@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886324830
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out a script to test the issue with chroot stores pretty quickly, and managed to bisect it down to a few commits that wouldn't build nix to test with. EDIT: To clarify, this is bisecting Nix and the `nix-build --store /path` issue, not NixOS. But I believe this issue to be the culprit of the NixOS issue.
```
#!/usr/bin/env bash

set -euo pipefail

chmod -R +w foo || true
rm -r foo || true

rev=$(git rev-parse --short HEAD)

if [ -e ./release.nix ]; then
    nix=$(nix-build ./release.nix -A build.x86_64-linux -o nix-$rev || exit 125)
elif [ -e ./default.nix ]; then
    nix=$(nix-build ./default.nix -o nix-$rev || exit 125)
else
    echo "Don't know how to build this"
    exit 125
fi

exec "$nix"/bin/nix-build "<nixpkgs>" -A fira-code --store $(pwd)/foo -o fira-code-$rev
```
But I was having trouble finding a known-bad commit on master. So I decided to start from the 2.3 maintenance branch, as that's the one I've actually reproduced the issue with. So with good: https://github.com/NixOS/Nix/commit/b774845af7a645b44bff69cf9f655c47fe4b9fb2 and bad: https://github.com/NixOS/Nix/commit/59acbc52208429c5e46c090acc6616f987a212c3, `git bisect run ./script.sh` narrowed down to these commits that all just failed to build the nix package to test with for whatever reason and so were skipped:
```
5713ff48c3bff410666b20ac6645b7d0b4d6b142
702d707fb12cd77dce2b553d36010c0995b7fb8e
3dbd83b9a196b8c58eda9b6033442bf2020a9f60
5e5013e2f6f29ea9e5f4db41a2450a3861105449
59acbc52208429c5e46c090acc6616f987a212c3
```
Of those, only https://github.com/NixOS/Nix/commit/3dbd83b9a196b8c58eda9b6033442bf2020a9f60 actually modifies Nix. And given the commit message, it seems like a likely culprit, though I haven't dug into it yet.
```
    Check the CA hash when importing stuff in the local store
    
    When adding a path to the local store (via `LocalStore::addToStore`),
    ensure that the `ca` field of the provided `ValidPathInfo` does indeed
    correspond to the content of the path.
    Otherwise any untrusted user (or any binary cache) can add arbitrary
    content-addressed paths to the store (as content-addressed paths don’t
    need a signature).
```
Reverting this commit on the version of Nix I was originally testing with (2.3.12) has resolved the issue. And considering I couldn't find a bad commit on master, this looks to me like it's a failed backport to 2.3 or something along those lines.
