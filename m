From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Mon, 28 Feb 2022 17:28:01 +0000
Message-ID: <162243.c1054491329@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1054491329
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is giving me all kinds of noisy errors because of other upstream stuff, but:

macOS:
```
$ nix-build $NIXPKGS -A qemu
/nix/store/d8whkgmadif7yx3qrjdsc661scnkax57-qemu-6.2.0
```

NixOS:
```
$ nix-build $NIXPKGS -A qemu
/nix/store/87myhvvhyj9nl4djcwif2bl0b9l69qyw-qemu-6.2.0
```

And from the `qemu` source directory on macOS, the 9pfs synth tests appear to pass with the new build too.
```
$ export QTEST_QEMU_BINARY=/nix/store/d8whkgmadif7yx3qrjdsc661scnkax57-qemu-6.2.0/bin/qemu-system-x86_64
$ cd build
$ tests/qtest/qos-test -m slow 
....
# End of x86_64 tests
```
