From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpython: add separateDebugInfo v2
Date: Sat, 20 Mar 2021 09:35:48 +0000
Message-ID: <110893.rc598088792@nixpkgs.nixlore.dev>
In-Reply-To: <110893.patch.049444dc6b48@nixpkgs.nixlore.dev>
References: <110893@nixpkgs.nixlore.dev> <110893.patch.049444dc6b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110893#discussion_r598088792
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -361,6 +361,11 @@ in with passthru; stdenv.mkDerivation {
>      # This allows build Python to import host Python's sysconfigdata
>      mkdir -p "$out/${sitePackages}"
>      ln -s "$out/lib/${libPrefix}/"_sysconfigdata*.py "$out/${sitePackages}/"
> +
> +    # debug info can't be separated from a static library and would otherwise be
> +    # left in place by a separateDebugInfo build. force its removal here to save
> +    # space in output.
> +    $STRIP -S $out/lib/${libPrefix}/config-*/libpython*.a || true

How do we deal with debug info in case of static builds? Do we always just remove it?

Aside from this question this PR looks good to me.
