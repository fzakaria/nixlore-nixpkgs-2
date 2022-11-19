From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sat, 19 Nov 2022 05:35:38 +0000
Message-ID: <201798.c1320807980@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1320807980
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my attempt at building Sapling from source: https://gist.github.com/pbar1/dfdcce442306e70f7bddabe3403276c8

Using the package definition in this gist, I was almost able to get the `sl` binary built using `buildRustPackage` - ran into these build failures:
```
error: failed to run custom build command for `bzip2-sys v0.1.11+1.0.8`
error: failed to run custom build command for `libz-sys v1.1.8`
error: failed to run custom build command for `lz4-sys v1.9.4`
error: failed to run custom build command for `libnghttp2-sys v0.1.7+1.45.0`
error: failed to run custom build command for `zstd-sys v2.0.1+zstd.1.5.2`
```

Adding each of those as dependencies to `buildInputs` (they weren't in there before) didn't fix things. Here's the actual error message - they were all `Permission denied` errors:
```
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }', /build/cargo-vendor-dir/zstd-sys-2.0.1+zstd.1.5.2/build.rs:184:58
```

Didn't pursue it any further after seeing that error; these builds take quite a long time.

Also had to generate a `Cargo.lock` file and copy it into the derivation, as upstream does not commit this file. `buildRustPackage` also seems to assume Cargo workspaces are in the source root and thus looks for `Cargo.toml` there when comparing it to the vendor-generated one; I hacked that by copying it to the root, but this could also just be user error on my part not knowing how to use `buildRustPackage` properly.

I left a TODO comment in this PR's package definition to the effect of: building Sapling is somewhat hard. Solving for building `sl` would be the first and largest step, and I feel we're almost there. The next step would be deducing how to replicate the other dependencies in `site-packages` via either a build or copy. For example, there's a shared object `conch_parser.so` that I haven't taken stock of yet.

Finally, looks like `node` is an optional dependency that's used to launch the interactive smartlog web view - not sure what to do with that, regarding baking it in or leaving it out and optional.

It's unfortunate that there's only a deb for `x86_64-linux` right now, but I think this repackaged deb is a good enough start so people can begin using `sl`, and then we can push the source build over the finish line.
