From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sun, 13 Mar 2022 02:11:37 +0000
Message-ID: <163878.c1066006544@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1066006544
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for installing MLIR tools:

* Use `LLVM_{BUILD,INSTALL}_TOOLS` instead of `LLVM_{BUILD,INSTALL}_UTILS` to generate the build / installation targets.  This helps but doesn't work as errors are produced attempting to install the tools into `${llvm.out}/bin`.
* MLIR uses `add_llvm_tool` in cmake which is defined in AddLLVM.cmake and sets the destination to `LLVM_TOOLS_INSTALL_DIR`.  For building LLVM this is fine (as it's `llvm.out`) but causes problems for any downstream consumers of that cmake code.  Which grep'ing llvm-project mono-repo suggests it's mostly MLIR doing this presently (and maybe other out-of-tree projects).
* Flang manages to avoid this (while another MLIR-based project I'm trying has issues) by using their own `add_flang_tool` cmake method, although offhand would suspect this isn't the only reason for this construction/effort.

Idea 1: Current approach: manually enumerate, explicitly build, and install the various utilities (and possibly have issues in other MLIR projects or in the future)

Idea 2: Patch llvm's cmake to let users of `add_llvm_tool` install to their /own/ installation directories?

Idea 3: Patch (and attempt to upstream) in a new `add_mlir_tool` or similar, mostly copying `add_llvm_tool` for our purposes (as seems often done-- `add_${project}_tool` definitions exist in many LLVM projects.

---

EDIT: The manual installation we're doing works fine (if not my favorite) for MLIR, and is enough for flang (hence this PR).  However as we pull in more projects using MLIR, these issues with how they try to install themselves will be more problematic (I've worked on two besides flang so far).
