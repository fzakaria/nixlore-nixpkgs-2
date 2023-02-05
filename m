From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: move jpylizer to nativeCheckInputs
Date: Sun, 05 Feb 2023 20:03:05 +0000
Message-ID: <214789.c1418251665@nixpkgs.nixlore.dev>
In-Reply-To: <214789@nixpkgs.nixlore.dev>
References: <214789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214789#issuecomment-1418251665
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 3404d6b0f764b640d0c5a3d59a496039e914f8c3 `openjpeg: move jpylizer to nativeCheckInputs` broke `openjpeg` tests in `staging` as:

```
$ nix build -f. openjpeg -L
...
openjpeg> running testsable to find executable: /build/source/build/build/jpylyzer
...
openjpeg>     ..................................................  Size: 799K
openjpeg>     ............................................. Size of output: 845K
openjpeg> Unable to find executable: /build/source/build/build/jpylyzer
openjpeg> Unable to find executable: /build/source/build/build/jpylyzer
...
```
