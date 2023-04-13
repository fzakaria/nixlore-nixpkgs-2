From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: fix cross
Date: Thu, 13 Apr 2023 22:50:29 +0000
Message-ID: <226081.c1507699948@nixpkgs.nixlore.dev>
In-Reply-To: <226081@nixpkgs.nixlore.dev>
References: <226081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226081#issuecomment-1507699948
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not working for me locally, when cherry-picked onto master. fails building the `pkgsCross.aarch64-multiplatform.rav1e` dep:

```
cargo:warning=cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
```

possibly caused by a rust bump in the last staging-next -> master merge?

**edit:** oh, i see: this PR is implicitly dependent on https://github.com/NixOS/nixpkgs/pull/225360
