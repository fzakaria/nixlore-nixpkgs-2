From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Tue, 02 May 2023 09:05:55 +0000
Message-ID: <115218.c1531132851@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1531132851
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libLLVM-10.so.1` can be fixed by symlinking:

```
postInstall = ''
    ln -s "${llvm_10.lib}/lib/libLLVM-10.so" "$out/lib/libLLVM-10.so.1"
''
```

It's an ubuntu-ism. Adding `xorg.libXfixes`, `xorg.libXxf86vm`, `expat` and `libdrm` fixes some more dependencies you marked.

Regarding `libglapi` I had the same problem while upgrading.
