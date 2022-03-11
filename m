From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Fri, 11 Mar 2022 00:08:58 +0000
Message-ID: <163443.c1064640668@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1064640668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation looks ok.

> I don't think we should hardcode paths in the test suite, so it'd be better to document all the examples that are supported. This should include at least
> 
> * packages as returned by `mkDerivation` and the like
> * strings with context containing a path, such as `"${pkgs.foo}/bin/foo"`
> * path values, such as produced by path literals such as `/nix/store/hash-foo`
>   
>   * path is added to context using `storePath`
> * strings without context such as `"/nix/store/hash-foo"`
>   
>   * path is added to context using `storePath`

Could you document these cases in a code comment? Otherwise, the next contributor will have to figure out the requirements and design decisions all over.
