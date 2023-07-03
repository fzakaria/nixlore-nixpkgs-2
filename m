From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Mon, 03 Jul 2023 11:37:19 +0000
Message-ID: <240660.c1618036420@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1618036420
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


With this:
```
postConfigure = ''
  cmakeFlagsArray+=(-DCMAKE_CTEST_ARGUMENTS="--timeout 3")
'';
```

the ctest command during nix-build becomes:
```
/nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/bin/ctest --force-new-ctest-process
```

Therefore, I think it needs to be in `preConfigure`, not `postConfigure`?

With this:
```
  preConfigure = ''
    cmakeFlagsArray+=(-DCMAKE_CTEST_ARGUMENTS="--timeout 3")
  '';
```

the ctest command during nix-build becomes:
```
/nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/bin/ctest --force-new-ctest-process --timeout\ 3
```

The `--timeout` with that command does not have any impact, I believe due to the "`\`" escape that gets appended before the space in ctest `--timeout` argument.
