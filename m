From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add outputs/ and source/
Date: Thu, 09 Jun 2022 21:43:44 +0000
Message-ID: <146410.c1151653301@nixpkgs.nixlore.dev>
In-Reply-To: <146410@nixpkgs.nixlore.dev>
References: <146410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146410#issuecomment-1151653301
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just had some "fun" with this

the [sip](https://pypi.org/project/sip/) python package has the folder `sip-6.6.1/sipbuild/module/source`

my workflow with nixpkgs:
download the source next to `default.nix`, in this case `pkgs/development/python-modules/sip/sip-6.6.1/`
run `git add pkgs/development/python-modules/sip/sip-6.6.1/` to make it visible for `nix build`
in the `default.nix` set `src = ./sip-6.6.1`
patch the source, build, patch, build, ...

problem: `sip` fails on runtime, because the `source` folder is not installed,
because it is ignored per `.gitignore`

workaround: dont use `nix build`, instead use `nix-build` which does not care about `.gitignore`

solution? make `.gitignore` more specific

```diff
-source/
+/source/
```
