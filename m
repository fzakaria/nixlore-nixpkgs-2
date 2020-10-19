From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Mon, 19 Oct 2020 14:16:08 +0000
Message-ID: <100947.c712190339@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-712190339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But why should it rebuild? Isn't `name` the same as `pname-version`? I look at `passthru` but doesn't this means that we need to duplicate the stuff like `pname` and `version` twice?

The point is: `name` will get passed to the derivation anyway, and will indeed be the same.

However, defining `pname` and `version` means they _also_ get passed to the derivation and set as environment variables during the actual build.

If you put `pname` and `version` into `passthru`, the build-time environment does not change.

A quick way is to leave `name` alone and just add `passthru` entries; a clean way is to add
```
let
  pname = "gtk+";
  version = "2.…";
in
```
before `stdenv.mkDerivation`, set `name="${pname}-${version}";` inside, then set `passthru = { inherit pname version; };` below inside the `mkDerivation` argument set.

(Note that I have not tested this, so please check it doesn't change the hash, and provides the things you want to have in evaluation — you might want to use `nix-instantiate --eval-only` for the latter check, by the way)
