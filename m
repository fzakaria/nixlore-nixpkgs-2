From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 12:49:45 +0000
Message-ID: <234859.rc1215502195@nixpkgs.nixlore.dev>
In-Reply-To: <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215502195
X-GitHub-Login: toonn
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

I understand making the LLVM man pages optional but maybe the cctools man pages don't need to be. Those don't need to be built, right?

Or do you consider them not all that useful?
