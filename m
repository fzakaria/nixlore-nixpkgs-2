From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persistent-cache-cpp: init at 1.0.5
Date: Mon, 27 Nov 2023 13:06:52 +0000
Message-ID: <259393.rc1406132638@nixpkgs.nixlore.dev>
In-Reply-To: <259393.patch.07130e98563c@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev> <259393.patch.07130e98563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393#discussion_r1406132638
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      url = "https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/commit/a590ffcccec252caa7b19a2922c678502069b057.patch";
> +      hash = "sha256-OhlsnUVhclt17brkncYkJ0+lXrJO671mtwopaAGPrtY=";
> +    })
> +
> +    # PersistentStringCacheImpl.exceptions test fails on LLVM's libcxx, it depends on std::system_error producing a very specific exception text
> +    # Expects "Unknown error 666", gets "unspecified generic_category error"
> +    # https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/blob/1.0.5/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp?ref_type=tags#L1298
> +    ./0001-persistent-cache-cpp-Lenient-exception-test-matching.patch

This looks very upstreamable. Would you be willing to?
