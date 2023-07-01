From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Sat, 01 Jul 2023 02:24:41 +0000
Message-ID: <240435.c1615370304@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1615370304
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs 

> Could you provide a test case?

Both `nix-build -A pkgsCross.gnu64-with-xcode.bash` and `nix-build -A pkgsCross.gnu64.bash` fail with:
```
...
error: builder for '/nix/store/gkd4g1mpcvhldnz6wbb3ivi39y95asmy-bash-5.2-p15-x86_64-unknown-linux-gnu.drv' failed with exit code 77;
       last 10 log lines:
       > checking build system type... x86_64-unknown-linux-gnu
       > checking host system type... x86_64-unknown-linux-gnu
       >
       > Beginning configuration for bash-5.2-release for x86_64-unknown-linux-gnu
       >
       > checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-gcc
       > checking whether the C compiler works... no
       > configure: error: in `/build/bash-5.2':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix-store -l /nix/store/gkd4g1mpcvhldnz6wbb3ivi39y95asmy-bash-5.2-p15-x86_64-unknown-linux-gnu.drv'.
...
```

in `config.log`:

```
...
configure:4383: checking whether the C compiler works
configure:4405: x86_64-unknown-linux-gnu-gcc    conftest.c  >&5
/nix/store/aak41hdhk3862k6c7w7vvlhm5c4bg5ad-binutils-2.40/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/aak41hdhk3862k6c7w7vvlhm5c4bg5ad-binutils-2.40/bin/ld: cannot find crti.o: No such file or directory
/nix/store/aak41hdhk3862k6c7w7vvlhm5c4bg5ad-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
...
```

`gnu64-with-xcode` is:
```diff
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 45b95c150fc..e8ed0d2d502 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -113,6 +113,10 @@ rec {
   gnu64 = { config = "x86_64-unknown-linux-gnu"; };
   gnu32  = { config = "i686-unknown-linux-gnu"; };
 
+  gnu64-with-xcode = gnu64 // {
+    xcodePlatform = "foo";
+  };
+
   musl64 = { config = "x86_64-unknown-linux-musl"; };
   musl32  = { config = "i686-unknown-linux-musl"; };
```

That's why I think it's the same root cause as https://github.com/NixOS/nixpkgs/issues/213453.
