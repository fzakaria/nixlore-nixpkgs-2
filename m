From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 13:00:25 +0000
Message-ID: <234859.rc1215506190@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1215502195@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1215502195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215506190
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,101 @@
> [...]
> +      cctoolsTool=''${tool/-/_}
> +      ln -s "${lib.getBin llvmPackages.llvm}/bin/llvm-$tool" "$out/bin/${targetPrefix}$cctoolsTool"
> +      ${lib.optionalString enableManpages ''linkManPage "${llvmPackages.llvm-manpages}" "llvm-$tool" "$cctoolsTool"''}
> +    done
> +
> +    for tool in ${toString cctools_bins}; do
> +      ln -s "${lib.getBin cctools-port}/bin/${targetPrefix}$tool" "$out/bin/${targetPrefix}$tool"
> +      ${lib.optionalString enableManpages ''linkManPage "${lib.getMan cctools-port}" "$tool"''}

There’s no harm in including them unconditionally. I was just trying to keep the semantics of `enableManpages` consistent by having it include either all or no man pages.

Let me know if I should make that change, though it wouldn’t affect users since building the man pages is the default. It’s only the stdenv that won’t build them (because it doesn’t need them).
