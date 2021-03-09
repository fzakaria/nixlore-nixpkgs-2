From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.7.1 -> 1.8.0
Date: Tue, 09 Mar 2021 08:21:50 +0000
Message-ID: <115173.c793533947@nixpkgs.nixlore.dev>
In-Reply-To: <115173@nixpkgs.nixlore.dev>
References: <115173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115173#issuecomment-793533947
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test `ocamlPackages.torch` in the future as well which is the outlier under packages that require `pytorch` (not in `pythonPackages`).

There is no need to test this, since the outcome is certain: it *will* break with every PyTorch/libtorch update. The libtorch C++ API is not fully stable yet and, as far as I am aware, there have always been API-breaking changes (except perhaps minor updates, but they are not very frequent). I also run into this, because I use the Rust libtorch binding (also by @LaurentMazare). Lesson learned: libtorch updates always need to be paired with binding updates.

However, it is probably too much to ask the current maintainers of the PyTorch derivation to also maintain the OCaml derivation (e.g. personally, I am not very familiar with the OCaml ecosystem). So, I encourage the maintainer of `ocamlPackages.torch` or anyone who has a stake in the OCaml Torch binding, to add themselves as a maintainer of the PyTorch derivation, so that they are notified when there are PRs that might effect the OCaml binding.
