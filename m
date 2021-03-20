From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpython: add separateDebugInfo v2
Date: Sat, 20 Mar 2021 12:25:27 +0000
Message-ID: <110893.rc598105400@nixpkgs.nixlore.dev>
In-Reply-To: <110893.rc598088792@nixpkgs.nixlore.dev>
References: <110893@nixpkgs.nixlore.dev> <110893.rc598088792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110893#discussion_r598105400
X-GitHub-Login: risicle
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

Various sources suggest that the thing to do is just put the whole debug static lib into the debug output. But doing this gets into the sticky situation of whether a `debug` output actually exists for platforms not supporting `separateDebugInfo`. And rather than doing something awkward that might break obscure platform x and get the whole PR reverted (again) I thought I'd keep this PR as straightforward as possible.
