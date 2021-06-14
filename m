From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Mon, 14 Jun 2021 13:48:16 +0000
Message-ID: <126583.c860699193@nixpkgs.nixlore.dev>
In-Reply-To: <126583@nixpkgs.nixlore.dev>
References: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583#issuecomment-860699193
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ErikMcClure See https://reviews.llvm.org/D99484 for some background. The surprising behavior comes up because these "GNU install dirs" can be absolute paths and outside the nominal prefix. (That is true of autoconf and cmake.)

The variables i am thinking of are https://github.com/llvm/llvm-project/blob/31b9acaec5797e409afb83d665fc8816d8a37940/llvm/cmake/modules/LLVMConfig.cmake.in#L87-L106
