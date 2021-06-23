From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 11:11:53 +0000
Message-ID: <127736.c866746987@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866746987
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the following error
```
     case "${var[@]}" in
            ^~
/nix/store/0ywdaif5l83acmzx5d1ysg8miiyy07p7-bootstrap-stage3-stdenv-darwin/setup:382: fatal: Can't index string with @
```

looking at the statements there is
`local var=pkgsBuildHost`
which makes me think there is one more level of indirection.
So thinking that
```
    # check if $pkgs is in the array referenced by var
    case "${!var}[@]" in
        *" $pkg "*) return 0 ;;
    esac
```
should do the trick
