From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libuv fails to build
Date: Thu, 01 Sep 2022 00:10:49 +0000
Message-ID: <189180.c1233576499@nixpkgs.nixlore.dev>
In-Reply-To: <189180@nixpkgs.nixlore.dev>
References: <189180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189180#issuecomment-1233576499
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output upstream is asking for (note the new `# msg` line):

```
not ok 27 - dlerror
# exit code 134
# Output from process `dlerror`:
# msg Dynamic loading not supported
# Assertion failed in test/test-dlerror.c on line 47: `strstr(msg, path) != NULL` (0 != 0)
```

The patch they sent covers the wrong assertion (it fails in line 46, patch inserts the debug stuff at line 54) so even if you got it to apply as-is, it wouldn't've given you any helpful output.

```sh
nix-build -E '
  with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/23028550cf3064f519bb302361c9500ebc837f92.tar.gz") { };

  pkgsStatic.libuv.overrideAttrs (oa: {
    prePatch = \'\'
      sed -i -e \'46i printf("msg %s\\\\n", msg ? msg : "(null)");\' test/test-dlerror.c
    \'\';
  })' --cores 36
```
