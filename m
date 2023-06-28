From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo-lang: init at 2.0.0
Date: Wed, 28 Jun 2023 21:17:35 +0000
Message-ID: <240400.c1612116005@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400#issuecomment-1612116005
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you elaborate on that? What exactly is missing?
> 
> The .nix file seems like it pulls from GitHub the precompiled (v1.1.0) version. Then, it starts to compile out of nowhere, then it runs some tests, and finishes by giving an error while testing

It doesn't pull a precompiled version... It compiles from source.

> 
> > What did you try to do? What command did you run?
> 
> `nix-shell -p cairo-lang` to create a nix-shell instance with all the cairo tools. While runnning the command, this error came up. _running on: macOS 13.4 with M1, nix-shell (Nix) 2.16.1_
> 
> ```
> error: test failed, to rerun pass `-p cairo-lang-runner --lib`
> 
> Caused by:
>   process didn't exit successfully: `/private/tmp/nix-build-cairo-1.1.0.drv-0/source/target/aarch64-apple-darwin/release/deps/cairo_lang_runner-57610ad6599a3fd9 --test-threads=8 '--skip=golden_test::sourcegen_ast'` (signal: 11, SIGSEGV: invalid memory reference)
> error: builder for '/nix/store/9gf3y5wlwpszwxgjr23n20r4mjv42icz-cairo-1.1.0.drv' failed with exit code 101;
>        last 10 log lines:
>        >
>        > test result: ok(B. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
>        >
>        >      Running unittests src/lib.rs (target/aarch64-apple-darwin/release/deps/cairo_lang_runner-57610ad6599a3fd9)
>        >
>        > running 8 tests
>        > error: test failed, to rerun pass `-p cairo-lang-runner --lib`
>        >
>        > Caused by:
>        >   process didn't exit successfully: `/private/tmp/nix-build-cairo-1.1.0.drv-0/source/target/aarch64-apple-darwin/release/deps/cairo_lang_runner-57610ad6599a3fd9 --test-threads=8 '--skip=golden_test::sourcegen_ast'` (signal: 11, SIGSEGV: invalid memory reference) or maybe there is a form to manually select the version you want? As you may notice, I started using nix not so long ago.
> ```

Yes macOS has problems with the test suite, figuring out this is open to Darwin maintainers of that package, I don't run Darwin, the easy fix is to disable that particular test for Darwin and the hard fix is to figure out.

> 
> ### proposed solution
> I would like to have the release candidate version of `cairo`. Maybe we can have two versions, and I maintain the RC one. I can rename the package version to `cairo-lang-rc` (and add it to `all-packages.nix`). Or maybe there is a way to specify the version you want (?). As you may notice, i started using nix not so long ago, so the process is a bit confusing to me, please let me know what should I do.

I don't think you need the RC version in nixpkgs, you haven't explained why this is needed at all, you can just have it locally or in your projects, even by overriding the original expression, which is changing the version of the current package.
Please take the time to familiarize yourself with Nix before going too fast.
