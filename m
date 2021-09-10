From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Import cargo lock updates
Date: Fri, 10 Sep 2021 20:34:52 +0000
Message-ID: <136434.c917194957@nixpkgs.nixlore.dev>
In-Reply-To: <136434@nixpkgs.nixlore.dev>
References: <136434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136434#issuecomment-917194957
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this one. https://github.com/NixOS/nixpkgs/pull/137303 tries to achieve the same thing.

This PR doesn't work for me:

```
    Updating git repository `https://github.com/KWARC/rust-libxml`
error: failed to get `libxml` as a dependency of package `testcrate v0.1.0 (/build/source)`

Caused by:
  failed to load source for dependency `libxml`

Caused by:
  Unable to update https://github.com/KWARC/rust-libxml?branch=master#14913eb0

Caused by:
  failed to clone into: /build/git/db/rust-libxml-d81a08cb24c2f4e4

Caused by:
  attempting to update a git repository, but --frozen was specified
builder for '/nix/store/yrbdgnfk2qwdsin1bc8gks7m3sypikqk-testcrate-0.1.0.drv' failed with exit code 101
```

Cargo.toml:
```
libxml = { git = "https://github.com/KWARC/rust-libxml", branch = "master" }
```

Cargo.lock:
```
source = "git+https://github.com/KWARC/rust-libxml?branch=master#14913eb077ad6d79a051b7f6b1f13e567588e998"
```

cargo-vendor-dir/.cargo/config:
```
[source."https://github.com/KWARC/rust-libxml"]
git = "https://github.com/KWARC/rust-libxml"
```

`branch = "master"` is missing in this case
