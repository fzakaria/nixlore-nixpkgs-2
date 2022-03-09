From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Wed, 09 Mar 2022 14:33:51 +0000
Message-ID: <163443.r904448595@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#pullrequestreview-904448595
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`builtins.storePath` should only be used when necessary, which is on store paths without a context.
`builtins.isPath` is only an approximation though. It used to be possible to use hardcoded store path strings as well. These can still be supported by adding a branch for strings without context. Note that `getContext` isn't supported by all Nix versions.

I don't think we should hardcode paths in the test suite, so it'd be better to document all the examples that are supported. This should include at least

 - packages as returned by `mkDerivation` and the like
 - strings with context containing a path, such as `"${pkgs.foo}/bin/foo"`
 - path values, such as produced by path literals such as `/nix/store/hash-foo`
    - path is added to context using `storePath`
 - strings without context such as `"/nix/store/hash-foo"`
    - path is added to context using `storePath`
