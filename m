From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*: Remove `outputSpecified` workaround where possible
Date: Mon, 27 Feb 2023 10:06:51 +0000
Message-ID: <218551.c1446044084@nixpkgs.nixlore.dev>
In-Reply-To: <218551@nixpkgs.nixlore.dev>
References: <218551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218551#issuecomment-1446044084
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other affected package is qtcreator:

```diff
- /nix/store/v5wkc9xsri9ra8aghl7g4md1f4x3gm7r-qtcreator-5.0.3.drv:{out}
+ /nix/store/2y5dgw7srynhn3zfvdn1p1dq0rdi1kc7-qtcreator-5.0.3.drv:{out}
• The set of input derivations named `clang-8.0.1` do not match
• The environments do not match:
    buildInputs=''
    /nix/store/04p2zzpfvv3mn7may1pad6gfvhkgj321-qtbase-5.15.8-dev /nix/store/7anaq8vz6fwi0z3s5wc6m3mfs2i253q1-qtscript-5.15.8-dev /nix/store/8s2j3xai8l0yzr4fm3qym4g76rgjjj3p-qtquickcontrols-5.15.8-dev /nix/store/3mfw8jb2b9bflwc3c261xcpls1lw93fx-qtdeclarative-5.15.8-dev /nix/store/4pma3312dam8mfi0qi6m76l7v4azb5i4-elfutils-0.188-dev /nix/store/d7ryxam6prab9i0rk1gwlbrdcpixlpiw-clang-8.0.1-dev ←/nix/store/6q89ap29qhzp1h0mxf9bwxjjxq9qvh17-clang-8.0.1←→/nix/store/ag3aj8k0lz0wykrp8xriv6dbfwvb8zgc-clang-8.0.1-dev→ /nix/store/nwl7f34bllizlgcrqv8mpkc9b36clv5h-llvm-8.0.1-dev
```

It still builds, and it's only the build inputs that are affected rather than the clang paths that get put in the source code in `preConfigure`, so I think it should be okay.  cc @akaWolf in case you want to test.
