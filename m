From: "ErikMcClure" <ErikMcClure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Tue, 15 Jun 2021 03:13:07 +0000
Message-ID: <126583.c861136614@nixpkgs.nixlore.dev>
In-Reply-To: <126583@nixpkgs.nixlore.dev>
References: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583#issuecomment-861136614
X-GitHub-Login: ErikMcClure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it appears that the way terra was relying on LLVM_INSTALL_PREFIX either isn't valid anymore, or was never valid. As a result I simply fixed this with an override to terra's internal CLANG_RESOURCE_DIR because I'm not sure any of those variables expose the specific clang include directories that it needs.
