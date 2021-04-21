From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 17:33:28 +0000
Message-ID: <120084.c824235387@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824235387
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan Thanks!
Cool that there is a more maintained fork now, and that it builds on regular rust.
As far as I can tell, it only has 5 commits on top of upstream.
Let's see where it goes.

Unfortunately, when trying to build it, I get:
```
nixpkgs-review pr 120084
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/120084/head:refs/nixpkgs-review/1
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-120084-1/nixpkgs b14062b75c4e8ef4dd4110282f7105be87f681d7
Preparing worktree (detached HEAD b14062b75c4)
Updating files: 100% (25504/25504), done.
HEAD is now at b14062b75c4 zfsUnstable: 2.0.4 -> 2.1.0-rc3
$ git merge --no-commit 0924d47a04689b2d061e8cef02ff2fc4c0037eb4
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-120084-1/build.nix
building '/nix/store/6kpf15hyr4i6a94xfpxkjrdwyh1n39mb-hunter-1.3.5.drv' on 'ssh://nixBuild@builder'...
[1/0/2 built] building hunter-1.3.5 on ssh://nixBuild@builder: error: build failed
error: build of '/nix/store/6kpf15hyr4i6a94xfpxkjrdwyh1n39mb-hunter-1.3.5.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/6kpf15hyr4i6a94xfpxkjrdwyh1n39mb-hunter-1.3.5.drv' failed with exit code 101
builder for '/nix/store/6kpf15hyr4i6a94xfpxkjrdwyh1n39mb-hunter-1.3.5.drv' failed with exit code 1; last 10 log lines:
     Compiling pin-project-lite v0.2.4
     Compiling getrandom v0.1.16
     Compiling memchr v2.3.4
  error: could not compile `version-compare`

  Caused by:
    process didn't exit successfully: `rustc --crate-name version_compare --edition=2018 /build/hunter-1.3.5-vendor.tar.gz/version-compare/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C embed-bitcode=no -C debug-assertions=off --cfg 'feature="default"' -C metadata=8d0e8559a6e5325f -C extra-filename=-8d0e8559a6e5325f --out-dir /build/source/target/release/deps -C linker=/nix/store/xicw4xz0fnd9kmbdlnj6kajd4wz5im7l-gcc-wrapper-10.2.0/bin/cc -L dependency=/build/source/target/release/deps --cap-lints allow` (signal: 7, SIGBUS: access to undefined memory)
  warning: build failed, waiting for other jobs to finish...
  error: build failed
  builder for '/nix/store/6kpf15hyr4i6a94xfpxkjrdwyh1n39mb-hunter-1.3.5.drv' failed with exit code 101
cannot build derivation '/nix/store/xlryyza6mhmx5zv0jbq0fhi09qy30qwq-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xlryyza6mhmx5zv0jbq0fhi09qy30qwq-env.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/120084
```

Any ideas?
