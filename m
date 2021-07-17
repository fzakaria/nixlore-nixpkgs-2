From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_*.llvm.dev`: "include/llvm/Config/config.h" is missing
Date: Sat, 17 Jul 2021 09:46:00 +0000
Message-ID: <130440.c881869109@nixpkgs.nixlore.dev>
In-Reply-To: <130440@nixpkgs.nixlore.dev>
References: <130440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130440#issuecomment-881869109
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is explicitly excluded from install process in LLVM's CMakeLists.txt `PATTERN "config.h" EXCLUDE`

But, as we break LLVM monorepo into smaller projects, the notion on "install" is changed:

The "config.h" is needed to build some in-monorepo projects (for example, some revisions of `lld`, `llvmPackages_11.lld` with llvm sources from git commit `4e813bbdf` if you need a test case)

This is before-install in monorepo's single-build approach, but after-`llvmPackages.llvm`-install in NixOS' approach of small projects with separate installations

cc @primeos
