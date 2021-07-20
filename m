From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.13.0-beta -> 0.13.1-beta
Date: Tue, 20 Jul 2021 09:34:40 +0000
Message-ID: <130735.c883248851@nixpkgs.nixlore.dev>
In-Reply-To: <130735@nixpkgs.nixlore.dev>
References: <130735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130735#issuecomment-883248851
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested hash with

```
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_3 git gnupg
set -euo pipefail

newVersion=$1

# Fetch release and GPG-verify the content hash
tmpdir=$(mktemp -d /tmp/lnd-verify-gpg.XXX)
repo=$tmpdir/repo
trap "rm -rf $tmpdir" EXIT
git clone --depth 1 --branch v${newVersion} -c advice.detachedHead=false https://github.com/lightningnetwork/lnd $repo
export GNUPGHOME=$tmpdir
# Fetch Roasbeefs's key (64-bit key ID: 372CBD7633C61696)
gpg --keyserver hkps://keyserver.ubuntu.com --recv-keys E4D85299674B2D31FAA1892E372CBD7633C61696 2> /dev/null
# Fetch Bitconner's key (64-bit key ID: E7D737B67FA592C7)
gpg --keyserver hkps://keyserver.ubuntu.com --recv-keys 9C8D61868A7C492003B2744EE7D737B67FA592C7 2> /dev/null
echo
echo "Verifying commit"
git -C $repo verify-commit HEAD
rm -rf $repo/.git
newHash=$(nix hash-path --base32 $repo)
rm -rf $tmpdir
echo $newHash
```
and functionality with nix-bitcoin test suite.
