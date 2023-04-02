From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: init at 0.15.5
Date: Sun, 02 Apr 2023 08:12:32 +0000
Message-ID: <224257.rc1155263671@nixpkgs.nixlore.dev>
In-Reply-To: <224257.rc1155193323@nixpkgs.nixlore.dev>
References: <224257@nixpkgs.nixlore.dev> <224257.rc1155193323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224257#discussion_r1155263671
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  patches = [
> +    # Without the hash, CMake will try to replace the `.zip` file
> +    ./Add-a-hash-to-the-googletest-binary.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    clang_15

Changed it to inherit `stdenv` and `lld` from `llvmPackages_latest`.
