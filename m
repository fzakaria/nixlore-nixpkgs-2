From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Tue, 06 Sep 2022 14:01:04 +0000
Message-ID: <189650.c1238194271@nixpkgs.nixlore.dev>
In-Reply-To: <189650@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#issuecomment-1238194271
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay using `lib.fakeHash` gave the same one as borg that is different than `fetchurl`:

```
$ nix-build . -A pkgsStatic.libuv

trying https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1575    0  1575    0     0   4664      0 --:--:-- --:--:-- --:--:--  4673
error: hash mismatch in fixed-output derivation '/nix/store/4pbw1l019wvnbad63qm7vl5zkz1nwpq9-3735.patch.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-6XsjrseD8a+ny887EKOX0NmHocLMXGf2YL13vkNHUZ0=
error: 1 dependencies of derivation '/nix/store/hps7980nbc8gl12m2qp06qldhwfzn5ls-libuv-static-x86_64-unknown-linux-musl-1.44.2.drv' failed to build
```

I updated this PR with that hash.
