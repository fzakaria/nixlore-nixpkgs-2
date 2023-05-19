From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppfront: init at unstable-2023-05-15
Date: Fri, 19 May 2023 08:20:00 +0000
Message-ID: <232736.rc1198683871@nixpkgs.nixlore.dev>
In-Reply-To: <232736.patch.9d980321f0e0@nixpkgs.nixlore.dev>
References: <232736@nixpkgs.nixlore.dev> <232736.patch.9d980321f0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232736#discussion_r1198683871
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cppfront/default.nix b/pkgs/development/compilers/cppfront/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "hsutter";
> +    rev = "ebe5ebc11303b11d29d6d40d498372c2bea07abd";
> +    sha256 = "sha256-PtRmN2HsDC6byXWR2iFepvEg1KBNeIsYm/LKqlFlZ7Y=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    $CXX source/cppfront.cpp -std=c++20 -o cppfront

there should be a build in method for setting flags, if you are just overriding the buildPhase to set flags.
for cmake it would be `cmakeFlags = [ ]` not quite sure what you would need in this case.
