From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Wed, 24 Jun 2020 11:38:32 +0000
Message-ID: <89954.c648767929@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-648767929
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I don't seem to have that issue. But yes, clang vs clang-wrapped did cause quite some headaches while I was experimenting.

The problem with your package is that I need an environment where I can *develop* the library, not just use it, so I need all the build dependencies as constantly updating hashes and using nix-build is not exactly my idea of a good developer experience. It is also very possible that I have no idea what I'm doing with nix-shell and there is a more elegant way to go about this that I'm just not aware of. I also need to set a number of environment variables in addition to OCL_ICD_VENDORS and POCL_DEVICES since the feature I am working on uses them for configuration. The configureCommand variables is just for convenience, cmake does not handle changing config very well so I tend to erase the build directory whenever I need to do that, at which point it is nice to not have to type out the annoyingly long cmake line over and over again.

Not sure about those missing symbols, but the warnings don't seem to relate to them? They are caused by pocl not exposing any device that it counts as GPU or Accelerator devices. This is because no device of that type is enabled with `POCL_DEVICES` (assuming you actually have one and built the relevant driver in pocl). Also a co-worker told me that the pthread device is likely working better than basic. (I mostly need the CPU backend for sanity checking so which one exactly I use is not so important. Both need LLVM though so that is not particularly relevant to this issue.)
