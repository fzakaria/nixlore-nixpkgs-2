From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acl2 build fails on macOS
Date: Tue, 09 Nov 2021 22:58:28 +0000
Message-ID: <145271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145271
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output from building the target `nixpkgs.acl2` on macOS:
```
   | While evaluating the form starting at line 104, column 0
   |   of #P"/nix/store/a51gzbivk7acz5h4j1dzxr2wfp4rmxx1-acl2-8.4/share/acl2/books/quicklisp/base-raw.lsp":
   | ;
   | ; compilation unit aborted
   | ;   caught 2 fatal ERROR conditions
   |
   |
   | HARD ACL2 ERROR in INCLUDE-RAW:  Load of "base-raw.lsp" failed with
   | the following message:
   | Unable to load foreign library (LIBSSL).
   |   Error opening shared object "/nix/store/7yjaqgbdijww7isjrvhz4ss0zfp3i9lw-
   | openssl-1.1.1l/lib/libssl.so":
   |   dlopen(/nix/store/7yjaqgbdijww7isjrvhz4ss0zfp3i9lw-openssl-1.1.1l/lib/libssl\
   | .so, 10): image not found.
```

Note that if I hack the patch file associated with the `acl2` derivation to use a `.dylib` extension, it builds fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145271
