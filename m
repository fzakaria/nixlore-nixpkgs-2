From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Mon, 19 Sep 2022 16:17:20 +0000
Message-ID: <162137.c1251241121@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1251241121
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on M1 it takes ~12 minutes to fail ;)

```
error: builder for '/nix/store/z33rpkr8j2g4xzwqy8gdvj2k7wa81i2b-rustc-1.63.0.drv' failed with exit code 2;
       last 10 log lines:
       >     Finished release [optimized] target(s) in 10m 25s
       > Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
       > Assembling stage1 compiler (x86_64-apple-darwin)
       > Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
       > error: process didn't exit successfully: `/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/build/bootstrap/debug/rustc -vV` (exit status: 254)
       > --- stderr
       > rustc exited with signal: 4
       >
       > Build completed unsuccessfully in 0:11:53
       > make: *** [Makefile:12: all] Error 1
```

Downside: it does indeed fail.
