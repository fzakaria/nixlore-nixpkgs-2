From: "oldaccountdeadname" <oldaccountdeadname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isl` tarball hosting on isl.gforge.inria.fr was shut down
Date: Fri, 29 Oct 2021 20:17:30 +0000
Message-ID: <141819.c955023618@nixpkgs.nixlore.dev>
In-Reply-To: <141819@nixpkgs.nixlore.dev>
References: <141819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141819#issuecomment-955023618
X-GitHub-Login: oldaccountdeadname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey - I'm running into this issue. Re "there may or may not be any consequences", it seems I can't get the stdenv to build (originating from rust-nightly in the mozilla nixpkgs overlay). Here's the trace:

```
error: 1 dependencies of derivation '/nix/store/ivkypsql6dxd68xwch8lxlnq0p535xzb-isl-0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r78iq205fyrlgbc8j0zy02ly1nsx6b57-gcc-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c4981mrh32m3qfj45h3rjfhk7wxydqrv-bootstrap-stage4-gcc-wrapper-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mr1jfhkg67f2jasb9i56k18wvac980h-perl-5.34.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bqfy8ydlxs0xhzqmy7rc3zjw60vwab6j-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilv0k727pwagf2sq0zv4mfd8dzb1v6yd-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7x6z4lndsf2bdmqk8risxixp2gpk5581-channel-rust-nightly.toml.drv' failed to build
```

I'm a bit confused about exactly what is having issues where, but it looks like gcc is relying on isl.gforge.inria.fr, which is ... more than a slight problem, if I'm interpreting this correctly.

Edit: looks like this only occurs when building `--no-substitute`.
