From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook fails badly with stdenvNoCC
Date: Wed, 15 Sep 2021 15:11:37 +0000
Message-ID: <137982.c920109532@nixpkgs.nixlore.dev>
In-Reply-To: <137982@nixpkgs.nixlore.dev>
References: <137982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137982#issuecomment-920109532
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I just tested and even after adding binutils which contains readelf, it fails on another line.
autoPatchelfHook seem to depend on CC. It fails on the last line here
```
autoPatchelfFile() {
    local dep rpath="" toPatch="$1"

    local interpreter
    interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
```
