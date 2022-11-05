From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 20:54:56 +0000
Message-ID: <189977.rc1014725922@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc988886200@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc988886200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014725922
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/patches/swift-nix-resource-root.patch b/pkgs/development/compilers/swift/compiler/patches/swift-nix-resource-root.patch
> @@ -0,0 +1,67 @@
> [...]
> +                                     SmallString<128> &LibPath) const {
> +   const llvm::Triple &T = getTriple();
> +
> ++  // Nix: We provide a `clang` symlink in the default Swift resource root, but
> ++  // prefer detecting the Clang resource root via NIX_CC, to allow swapping in
> ++  // a different stdenv. However, always honor a user-provided `-resource-dir`.
> ++  auto nixCC = llvm::sys::Process::GetEnv("NIX_CC");
> ++  if (nixCC && !Args.hasArgNoClaim(options::OPT_resource_dir)) {

I couldn't find a way for ClangImporter, unfortunately. I don't believe there is a way to access the frontend arguments there. Probably because ClangImporter is used outside the frontend as well.
