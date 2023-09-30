From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_rocm.llvm explore splitting the output
Date: Sat, 30 Sep 2023 16:41:08 +0000
Message-ID: <242401.c1741810448@nixpkgs.nixlore.dev>
In-Reply-To: <242401@nixpkgs.nixlore.dev>
References: <242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242401#issuecomment-1741810448
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting the output aside from the current split outputs will likely require patching llvm.
`bin` and `dev` end up with cyclical references, `lib` has it's own problems with llvm since things are set manually in the cmake files.
I wonder if we could do what we currently do with bcachefs and linux, and use the rocm llvm repo as a patch to the corresponding version? This way we could use the relevant llvm derivation's split outputs and patches.
