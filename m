From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Sat, 20 Feb 2021 22:29:30 +0000
Message-ID: <113817.rc579717724@nixpkgs.nixlore.dev>
In-Reply-To: <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r579717724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,152 @@
> [...]
> +    openssl curl
> +  ];
> +
> +  makeFlags = [
> +    # Use shared mrustc/minicargo/llvm instead of rebuilding them
> +    "MRUSTC=${mrustc}/bin/mrustc"
> +    "MINICARGO=${mrustc-minicargo}/bin/minicargo"
> +    "LLVM_CONFIG=${llvm_7}/bin/llvm-config"

I think we should use buildPackages.llvm_7 here to not break cross compiling.
