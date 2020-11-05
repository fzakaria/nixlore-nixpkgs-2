From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Thu, 05 Nov 2020 12:18:38 +0000
Message-ID: <102766.c722342873@nixpkgs.nixlore.dev>
In-Reply-To: <102766@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#issuecomment-722342873
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I added this target locally, and it works.
```nix
  mmix-embedded = {
    config = "mmix";
    libc = "newlib";
  };
```
However GNU hello's diff seems to be very small. Are they really different targets?
```diff
diff --git a/hello_mmixware.txt b/hello_mmixware-embedded.txt
index 99e4e08..0ca8e94 100644
--- a/hello_mmixware.txt
+++ b/hello_mmixware-embedded.txt
@@ -1,4 +1,4 @@
-00000000: 9809 0101 5fa2 a96c 9801 0002 0000 0000  ...._..l........
+00000000: 9809 0101 5fa3 ea56 9801 0002 0000 0000  ...._..V........
 00000010: 0000 0100 6000 0000 0000 0000 0000 0000  ....`...........
 00000020: 0002 9758 0000 0000 0002 983c 2000 0000  ...X.......< ...
 00000030: 0000 0000 2000 0000 0000 1480 e3ff 0020  .... .......... 
```
