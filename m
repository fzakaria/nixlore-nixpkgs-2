From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 18 Jan 2023 07:27:18 +0000
Message-ID: <194634.rc1073174253@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc1073157093@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc1073157093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1073174253
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -0,0 +1,354 @@
> [...]
> +    repo = "llvm-project";
> +    inherit rev sha256;
> +  };
> +
> +  inherit (releaseInfo) release_version version;
> +
> +  llvm_meta = {
> +    license     = lib.licenses.ncsa;

Ah, good catch; it looks like the [re-licensing effort](https://foundation.llvm.org/docs/relicensing/) is [still ongoing](https://blog.llvm.org/posts/2022-08-14-relicensing-update/).

I'll add [`llvm-exception`](https://github.com/NixOS/nixpkgs/blob/16d623c3fcf3d47d7e9d13105bae0ad913db7223/lib/licenses.nix#L637-L640) to the list (and update the other llvm v8+ package sets in another PR).
