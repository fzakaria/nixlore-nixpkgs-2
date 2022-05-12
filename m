From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Thu, 12 May 2022 19:49:46 +0000
Message-ID: <165406.c1125363781@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1125363781
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This iteration seems to break `buildRustPackage` derivations that have an empty list of dependencies, e.g. `elfcat`. This is because the behavior of `cargo vendor` changed.

Before (first line is stderr of course):

```
To use vendored sources, add this to your .cargo/config.toml for this project:

[source.vendored-sources]
directory = "elfcat-1.0-vendor.tar.gz"
```

After (what you see is stderr, stdout is empty):

```
There is no dependency to vendor in this project.
```

This breaks the `cargo-vendor-normalise` script.
