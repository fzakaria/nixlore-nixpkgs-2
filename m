From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 11:41:20 +0000
Message-ID: <256884.rc1339993189@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1339993189
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +      microsoft-gsl
> +      nlohmann_json
> +
> +      # Dependencies of the compiled just-mr
> +      curl
> +      libarchive
> +    ]
> +    ++ lib.optional useClang clang;

I don't think this will do the right thing. You probably want to switch to `clangStdenv.mkDerivation` rather than just add the package here. Unless I misunderstood this and there's a point in having clang installed alongside gcc during the build?

If the idea is to allow switching to clang during compilation I'd just skip it, because instead of `{ useClang=true; }`, the user can directly do `{ stdenv=clangStdenv; }`.
