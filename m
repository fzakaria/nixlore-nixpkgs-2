From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 104.0.5112.101 -> 105.0.5195.52
Date: Thu, 01 Sep 2022 07:15:16 +0000
Message-ID: <189033.c1233848249@nixpkgs.nixlore.dev>
In-Reply-To: <189033@nixpkgs.nixlore.dev>
References: <189033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189033#issuecomment-1233848249
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that comment certainly does **not** apply to NixOS:

```
  # On Linux, statically link libffi.  This is necessary to prevent a situation
  # where the runtime version of libffi is different from the build-time version
  # from the sysroot.
```
So I'd say either revert this change or maybe try `pkgs.pkgsStatic.libffi`? The latter would still require patching since our `.a` file is called `libffi.a`.
