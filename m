From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc broken on musl
Date: Fri, 01 Jul 2022 12:34:48 +0000
Message-ID: <179242.c1172299535@nixpkgs.nixlore.dev>
In-Reply-To: <179242@nixpkgs.nixlore.dev>
References: <179242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179242#issuecomment-1172299535
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For good measure I confirmed that patches would still be required with the latest rust release:

Cherry-picked https://github.com/yu-re-ka/nixpkgs/commit/8f19732b39549a243d53dc2e596ccfd9e05b2f6b and https://github.com/yu-re-ka/nixpkgs/commit/70a191471cc247cb15bc05c563b8a8787acc5fb3

```
error: builder for '/nix/store/006c24x6vz14y14rhqd1gv4iywvgbizg-cargo-1.61.0.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling toml_edit v0.13.4
       >    Compiling rustc-workspace-hack v1.0.0 (/build/rustc-1.61.0-src/src/tools/rustc-workspace-hack)
       >    Compiling crates-io v0.34.0 (/build/rustc-1.61.0-src/src/tools/cargo/crates/crates-io)
       >    Compiling rustfix v0.6.0
       > error: failed to run custom build command for `cargo v0.62.0 (/build/rustc-1.61.0-src/src/tools/cargo)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.61.0-src/target/release/build/cargo-a49088ef4874356c/build-script-build` (signal: 11, SIGSEGV: invalid memory reference)
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
