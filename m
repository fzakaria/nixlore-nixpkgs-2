From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libXdmcp-1.1.3: No such file or directory
Date: Thu, 05 May 2022 20:32:41 +0000
Message-ID: <171707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171707
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build ".#xorg.libxcb" --rebuild
note: keeping build directory '/tmp/nix-build-libxcb-1.14.drv-0'
error: getting status of '/nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3': No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. do something weird with `nix build ".#xorg.libXfixes" --option substitute false`
2. run `nix build ".#xorg.libxcb" --rebuild`



```
$ nix build ".#xorg.libXdmcp" && ls -l result
result@ ⇒ /nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3
```

```
$ nix build ".#xorg.libXdmcp.dev"
$ nix path-info -rsSh ./result-dev | LC_ALL=C sort -hk3
/nix/store/ik4qlj53grwmg7avzrfrn34bjf6a30ch-libunistring-1.0  	  1.7M	  1.7M
/nix/store/w3zngkrag7vnm7v1q8vnqb71q6a1w8gn-libidn2-2.3.2     	254.1K	  2.0M
/nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3    	 31.6K	 31.2M
/nix/store/h9xf7z0g2d016ml666r9ppjgizplixm9-libXdmcp-1.1.3-dev	  8.2K	 31.2M
/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115    	 29.2M	 31.2M

$ nix why-depends $(chase result-dev) /nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3 --all --precise
/nix/store/h9xf7z0g2d016ml666r9ppjgizplixm9-libXdmcp-1.1.3-dev
└───lib/pkgconfig/xdmcp.pc: …prefix=/nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3.exec_prefix=${pr…
    nix-support/propagated-build-inputs: … /nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3…
    → /nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171707
