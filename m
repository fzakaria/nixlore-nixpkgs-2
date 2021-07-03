From: "endofunky" <endofunky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd: binary not present
Date: Sat, 03 Jul 2021 11:56:14 +0000
Message-ID: <128909.c873396371@nixpkgs.nixlore.dev>
In-Reply-To: <128909@nixpkgs.nixlore.dev>
References: <128909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128909#issuecomment-873396371
X-GitHub-Login: endofunky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing me trouble right now as well. Perhaps an issue in the `unpackPhase` for clang 12:

```
    unpackPhase = ''
      unpackFile $src
      mv clang-* clang
      sourceRoot=$PWD/clang
      unpackFile ${clang-tools-extra_src}
    '';
```

For previous clang versions it includes an extra `mv`:

```
   unpackPhase = ''
      unpackFile $src
      mv clang-* clang
      sourceRoot=$PWD/clang
      unpackFile ${clang-tools-extra_src}
      mv clang-tools-extra-* $sourceRoot/tools/extra
    '';
```
