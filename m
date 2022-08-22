From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Mon, 22 Aug 2022 09:02:45 +0000
Message-ID: <170534.c1222064219@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1222064219
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following few (error) logs that might help to understand the updated package's values of `buildNoDefaultFeatures` and `doCheck`.

Each of the errors occurs, when
```
Compiling meilisearch-http v0.28.1 (/build/source/meilisearch-http)`
```

---

With ` doCheck = true` (and `buildNoDefaultFeatures = true`)

```
error: couldn't read /build/source/target/x86_64-unknown-linux-gnu/release/build/meilisearch-http-4f6b737478e94d90/out/generated.rs: No such file or directory (os error 2)
 --> meilisearch-http/tests/dashboard/mod.rs:8:9
  |
8 |         include!(concat!(env!("OUT_DIR"), "/generated.rs"));
  |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |
  = note: this error originates in the macro `include` (in Nightly builds, run with -Z macro-backtrace for more info)
  ```

---  

  When compiling with the [default features](https://github.com/meilisearch/meilisearch/blob/22aa349e31bc7662a065f4dc3229a93abd1f1f33/meilisearch-http/Cargo.toml#L90) not disabled (`buildNoDefaultFeatures = false`), it tries to download the meilisearch mini-dashboard repo during compilation process.

  ```
The following warnings were emitted during compilation:

warning: vergen: could not find repository from '/build/source/meilisearch-http'; class=Repository (6); code=NotFound (-3)

error: failed to run custom build command for `meilisearch-http v0.28.1 (/build/source/meilisearch-http)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/meilisearch-http-b67736c40cd9403b/build-script-build` (exit status: 101)
  --- stdout
  cargo:warning=vergen: could not find repository from '/build/source/meilisearch-http'; class=Repository (6); code=NotFound (-3)

  --- stderr
  thread 'main' panicked at 'Could not load the mini-dashboard assets: error sending request for url (https://github.com/meilisearch/mini-dashboard/releases/download/v0.2.1/build.zip): error trying to connect: dns error: failed to lookup address information: Temporary failure in name resolution

  Caused by:
      0: error trying to connect: dns error: failed to lookup address information: Temporary failure in name resolution
      1: dns error: failed to lookup address information: Temporary failure in name resolution
      2: failed to lookup address information: Temporary failure in name resolution', meilisearch-http/build.rs:9:44
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  ```
