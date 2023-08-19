From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Sat, 19 Aug 2023 20:52:10 +0000
Message-ID: <246577.c1685110406@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1685110406
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried llvmPackages_git as well but that seems broken in new ways I'm not willing to dig into in the scope of this PR. Maybe later?

llvmPackages_git issues
```
error:
       … while evaluating the attribute 'stdenv' of the derivation 'hello-x86_64-unknown-linux-gnu-2.12.1'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7:

          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let

       … while evaluating the attribute 'defaultNativeBuildInputs' of the derivation 'stdenv-linux'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/default.nix:96:14:

           95|     // {
           96|       inherit name;
             |              ^
           97|       inherit disallowedRequisites;

       … while evaluating the attribute 'depsTargetTargetPropagated' of the derivation 'x86_64-unknown-linux-gnu-clang-wrapper-15.0.7'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7:

          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'libcxx-x86_64-unknown-linux-gnu-15.0.7'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7:

          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let

       … while evaluating the attribute 'cmakeFlags' of the derivation 'libcxxabi-x86_64-unknown-linux-gnu-15.0.7'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7:

          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let

       … while evaluating the attribute 'stdenv' of the derivation 'libcxx-headers-x86_64-unknown-linux-gnu-15.0.7'

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7:

          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let

       error: infinite recursion encountered

       at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:329:14:

          328|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          329|       inherit stdenv;
             |              ^
```
