From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output of packages using jemalloc-sys rust crate is dependend on host kernel pagesize
Date: Sun, 23 Jul 2023 21:04:35 +0000
Message-ID: <202863.c1646958927@nixpkgs.nixlore.dev>
In-Reply-To: <202863@nixpkgs.nixlore.dev>
References: <202863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202863#issuecomment-1646958927
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, this affects all users running NixOS on Apple hardware by way of <https://github.com/tpwrules/nixos-apple-silicon>'s Asahi Linux kernel and other packages.

From Asahi Linux's [initial alpha release notes](https://asahilinux.org/2022/03/asahi-linux-alpha-release/#known-broken-applications):

> The Asahi Linux kernel is compiled to use 16K pages. This both performs better, and is required with our kernel branch right now in order to work properly with the M1’s IOMMUs. Unfortunately, some Linux software has [problems running with 16K pages](https://github.com/AsahiLinux/docs/wiki/Software-known-to-have-issues-with-16k-page-size).

As suggested in <https://github.com/sharkdp/fd/issues/1085>, passing the `JEMALLOC_SYS_WITH_LG_PAGE=16` environment variable definition to the build process works to resolve the issue.

So, at least in the case of `fd`, that patch could be simplified to the following (tested locally):
```diff
diff --git a/pkgs/tools/misc/fd/default.nix b/pkgs/tools/misc/fd/default.nix
index b1845451491..ff603112a6a 100644
--- a/pkgs/tools/misc/fd/default.nix
+++ b/pkgs/tools/misc/fd/default.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  JEMALLOC_SYS_WITH_LG_PAGE = 16;
+
   # skip flaky test
   checkFlags = [
     "--skip=test_owner_current_group"
```
But I'm guessing that this case-by-case workaround isn't the most efficient way to provide a fix – #243324 seems simpler.
