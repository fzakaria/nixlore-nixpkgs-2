From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_12.llvm fails to build on wendy
Date: Sat, 17 Apr 2021 00:53:10 +0000
Message-ID: <119673.c821739087@nixpkgs.nixlore.dev>
In-Reply-To: <119673@nixpkgs.nixlore.dev>
References: <119673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119673#issuecomment-821739087
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has primarily become apparent because the configuration was changed in NixOS/nixos-org-configurations#146 to make wendy only build big-parallel jobs. Since llvm is big-parallel, this means that wendy will now usually get selected for building llvm, since the load is otherwise pretty low. Previous successful builds of llvmPackages_12.llvm have been using one of the packet builders instead, which are using a newer CPU for which LLVM has a scheduling machine model.
