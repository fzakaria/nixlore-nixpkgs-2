From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.llvm: fix building on older CPUs
Date: Sat, 17 Apr 2021 22:38:41 +0000
Message-ID: <119676.rc615312456@nixpkgs.nixlore.dev>
In-Reply-To: <119676.rc615312043@nixpkgs.nixlore.dev>
References: <119676@nixpkgs.nixlore.dev> <119676.rc615312043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119676#discussion_r615312456
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/exegesis-force-bdver2.patch b/pkgs/development/compilers/llvm/exegesis-force-bdver2.patch
> @@ -0,0 +1,11 @@
> +diff --git a/test/tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s b/test/tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s
> +index 3fc1f31d54dc..a4c9bdd92131 100644
> +--- a/test/tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s
> ++++ b/test/tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s
> +@@ -1,5 +1,6 @@
> + # RUN: llvm-exegesis -mode=uops -opcode-name=CMOV16rm  -benchmarks-file=%t.CMOV16rm-uops.yaml
> + # RUN: FileCheck -check-prefixes=CHECK-YAML -input-file=%t.CMOV16rm-uops.yaml %s
> ++# RUN: sed -i 's,cpu_name:.*,cpu_name: bdver2,g' %t.CMOV16rm-uops.yaml

No particular reason; it could be one line higher. It doesn't affect any of the lines that FileCheck is checking so it doesn't really make much of a difference.
