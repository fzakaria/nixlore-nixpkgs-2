From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sat, 21 Nov 2020 00:31:28 +0000
Message-ID: <104425.c731474464@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731474464
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason adding `binutils.bintools` to nativeBuildInputs causes linker errors - I think it is detected incorrectly by cmake instead of the stdenv tools.

But I am able to fix `test.debug_prefix_map` with
```
  postPatch = ''
    sed -i 's/HOST_OS_APPLE=true/HOST_OS_APPLE=false/g' test/run
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    sed -i 's|objdump -W|${binutils.bintools}/bin/objdump -W|g' test/run
  '';
```

Btw, feel free to add me as a maintainer and I'll help out with the darwin story in the future.
