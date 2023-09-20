From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang -std=c++11 does not find C++ headers
Date: Wed, 20 Sep 2023 20:59:40 +0000
Message-ID: <256360.c1728417668@nixpkgs.nixlore.dev>
In-Reply-To: <256360@nixpkgs.nixlore.dev>
References: <256360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256360#issuecomment-1728417668
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not sure whether or not this is working as intended, but it seems that explicitly passing something like `-isystem /nix/store/nrc9pw6a2kf5rm6indqyj4yvk3bb6wwb-libcxx-11.1.0-dev/include/c++/v1` to `clang` solves the issue.

It still doesn't solve the issue with Bazel's auto-configured toolchain, since it would not recognise the `/nix/store/…` path as a system include path and wouldn't add it, not even as a user-defined `--cxxopt` since it is outside the execution root.
