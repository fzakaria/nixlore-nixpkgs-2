From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Mon, 16 May 2022 15:00:41 +0000
Message-ID: <173027.rc873836094@nixpkgs.nixlore.dev>
In-Reply-To: <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev> <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#discussion_r873836094
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -1,39 +1,29 @@
> [...]
> -  '';
> +  tags = [ "pkcs11" ];
>  
> -  #doCheck = true; # broken by tzdata: 2018g -> 2019a
> -  checkPhase = ''
> -    make test PKGS=github.com/theupdateframework/notary/cmd/notary
> -  '';
> +  checkFlags = [ "-short" ];

`checkFlags` don't actually work in `buildGoModule`

`buildGoDir test $checkFlags "$pkg"`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L246

here `$checkFlags` will just replace `d=$2`'s value which should be `$pkg`

```
      buildGoDir() {
        local d; local cmd;
        cmd="$1"
        d="$2"
        . $TMPDIR/buildFlagsArray
        local OUT
        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" ''${tags:+-tags=${lib.concatStringsSep "," tags}} ''${ldflags:+-ldflags="$ldflags"} -v -p $NIX_BUILD_CORES $d 2>&1)"; then
          if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
            echo "$OUT" >&2
            return 1
          fi
        fi
        if [ -n "$OUT" ]; then
          echo "$OUT" >&2
        fi
        return 0
      }
```

This is what I do in infracost:

```
preCheck = ''
    # checkFlags aren't correctly passed through via buildGoModule so we use buildFlagsArray
    # -short only runs the unit-tests tagged short
    buildFlagsArray+="-short"
```


---

before:

```
running tests
?       github.com/theupdateframework/notary    [no test files]
?       github.com/theupdateframework/notary    [no test files]
# ... etc ...
?       github.com/theupdateframework/notary    [no test files]
?       github.com/theupdateframework/notary    [no test files]
```

after:

```
Building subPackage ./version
running tests
=== RUN   Test0Dot1Migration
--- PASS: Test0Dot1Migration (0.00s)
=== RUN   Test0Dot3Migration
--- PASS: Test0Dot3Migration (0.00s)
=== RUN   Test0Dot1RepoFormat
time="2022-05-16T13:06:43Z" level=warning msg="Error while downloading remote metadata, using cached timestamp - this might not be the latest version available remotely"
--- PASS: Test0Dot1RepoFormat (0.05s)
=== RUN   Test0Dot3RepoFormat
time="2022-05-16T13:06:43Z" level=warning msg="Error while downloading remote metadata, using cached timestamp - this might not be the latest version available remotely"
    backwards_compatibility_test.go:285:
                Error Trace:    backwards_compatibility_test.go:285
                Error:          Received unexpected error:
                                trust server rejected operation.
                Test:           Test0Dot3RepoFormat
--- FAIL: Test0Dot3RepoFormat (0.02s)
=== RUN   TestDownloading0Dot1RepoFormat
--- PASS: TestDownloading0Dot1RepoFormat (0.00s)
=== RUN   TestDownloading0Dot3RepoFormat
--- PASS: TestDownloading0Dot3RepoFormat (0.00s)
=== RUN   TestInitRepositoryManagedRolesIncludingRoot
--- PASS: TestInitRepositoryManagedRolesIncludingRoot (0.00s)
=== RUN   TestInitRepositoryManagedRolesInvalidRole
--- PASS: TestInitRepositoryManagedRolesInvalidRole (0.00s)
=== RUN   TestInitRepositoryManagedRolesIncludingTargets
--- PASS: TestInitRepositoryManagedRolesIncludingTargets (0.00s)
=== RUN   TestInitRepositoryManagedRolesIncludingTimestamp
--- PASS: TestInitRepositoryManagedRolesIncludingTimestamp (0.01s)
# ... etc ...
```

Since there are failures I'm diving into them. Quite a lot of network issues. One or two file missing issues. And also some non-unique key generation errors which is very worrying.
