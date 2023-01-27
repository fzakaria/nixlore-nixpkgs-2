From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Fri, 27 Jan 2023 13:44:12 +0000
Message-ID: <209536.rc1088976746@nixpkgs.nixlore.dev>
In-Reply-To: <209536.rc1064144224@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.rc1064144224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1088976746
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  nativeBuildInputs = [ cmake python3 ]
> +    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +
> +  buildInputs = lib.optionals (!headersOnly) [ libcxxabi ];
> +
> +  cmakeFlags = [
> +    "-DLLVM_ENABLE_RUNTIMES=libcxx"
> +    "-DLIBCXX_CXX_ABI=${lib.optionalString (!headersOnly) "system-"}libcxxabi"

I have reapplied this patch in the rebase. It should build correctly 15.0.7
