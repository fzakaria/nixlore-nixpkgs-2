From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetBSD headers are overridden by GCC's
Date: Mon, 19 Apr 2021 00:28:43 +0000
Message-ID: <119839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    nix-build -A pkgsCross.x86_64-netbsd.coreutils

Fails (even on staging) because it tries to use ssp/unistd.h from GCC instead of netbsd.headers.  We need to make sure that netbsd.headers' header files are preferred over GCC's built-in ones.  We can show that this is what's causing coreutils to fail, because if we add the following then it works:

    NIX_CFLAGS_COMPILE = [ "-isystem" "${buildPackages.netbsd.headers}/include" ];

But I'm not sure what the best way to make it so that netbsd.headers is always used is.  Some options I've thought of:

- Add a setupHook to netbsd.headers that adds the -isystem flag
- Add -isystem in the CC wrapper
- Patch gcc

I'm hoping somebody with more experience in how C compilers work in Nixpkgs can help point us in the right direction.

For an example of another project struggling with this same bug, see https://github.com/rumpkernel/rumprun/issues/14.  That thread was helpful to me understanding the issue.

cc @Ericson2314 @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119839
