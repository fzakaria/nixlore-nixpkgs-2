From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Mon, 06 Jul 2020 08:45:05 +0000
Message-ID: <92229.c654100769@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-654100769
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually all of this patching feels a bit brittle. Maybe we could add a test of sorts, that runs all of the functions and completions through `fish -n` in an isolated environment, checking that they parse successfully? That should hopefully cover any referenced commands that we don't know of, at least those that are statically known.

I had some success with this script:
```
#!/usr/bin/env nix-shell
#! nix-shell -p fish -p findutils -p coreutils -i bash
fish_path=$(nix eval --raw '(with import <nixpkgs> {}; (lib.makeBinPath [ fish ]))')

fakebin=$(mktemp -d)

find result/share/fish/functions -type f -name '*.fish' -print0 | while read -d $'\0' f
do
  env PATH="$fish_path" fish -n "$f" && echo "file $f: ok" || echo "file $f: failure"
done

find result/share/fish/completions -type f -name '*.fish' -print0 | while read -d $'\0' f
do
  cmd=$(basename -s '.fish' "$f")
  touch "$fakebin/$cmd"
  chmod a+x "$fakebin/$cmd"
  env PATH="$fish_path:$fakebin" fish -n "$f" && echo "file $f: ok" || echo "file $f: failure"
  rm "$fakebin/"*
done
```
It also produces some false positives, mostly due to cross references of the functions / completions. Still it looks like we are overlooking quite a few references: `uname ls dircolors seq sh ` ~type~ `tail perl cut uniq`
