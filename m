From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tz: init at 0.4
Date: Tue, 23 Mar 2021 21:27:40 +0000
Message-ID: <117383.r619098334@nixpkgs.nixlore.dev>
In-Reply-To: <117383@nixpkgs.nixlore.dev>
References: <117383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117383#pullrequestreview-619098334
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems to work using Nix on Gentoo.
just the fixup phase prints a warning, but I guess it can be ignored and might be expected for go executables:
```
running tests
=== RUN   TestSetupZone
--- PASS: TestSetupZone (0.00s)
=== RUN   TestSetupZoneWithCustomNames
--- PASS: TestSetupZoneWithCustomNames (0.00s)
=== RUN   TestUpdateIncHour
--- PASS: TestUpdateIncHour (0.00s)
=== RUN   TestUpdateDecHour
--- PASS: TestUpdateDecHour (0.00s)
=== RUN   TestUpdateQuitMsg
--- PASS: TestUpdateQuitMsg (0.00s)
PASS
ok      github.com/oz/tz        0.003s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4
shrinking /nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4/bin/tz
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
strip is /nix/store/xdii8qvch5h8chyp0z2is2qzky565w68-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4/bin 
patching script interpreter paths in /nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4
checking for references to /build/ in /nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/isqh0qll1359zqsjq06bky1gflqq9dg1-tz-0.4
```

Reviewed-by: fogti <fogti@users.noreply.github.com>
