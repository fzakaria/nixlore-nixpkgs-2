From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 15:13:36 +0000
Message-ID: <116747.rc596965339@nixpkgs.nixlore.dev>
In-Reply-To: <116747.rc596904732@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.rc596904732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r596965339
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +{ xcodeWrapperArgs ? { }
> +, xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs
> +, androidPkgs ? androidenv.androidPkgs_9_0.androidsdk }:
> +
> +let
> +  inherit (stdenv) isDarwin;
> +  inherit (lib) optional strings;
> +in buildGoPackage rec {

I tried out `buildGoModule` but it seems to fail on tests. I'll have to investigate that.
```
=== RUN   TestGobind
=== RUN   TestGobind/GOPATH
    gobind_test.go:117: go tool not available: 'go env GOROOT' does not match runtime.GOROOT:
                go env: /nix/store/pc8lwdfhcljkmmmjnwdanfhp7bqj4lh3-go-1.15.10/share/go
                GOROOT: go
=== RUN   TestGobind/Modules
    gobind_test.go:117: go tool not available: 'go env GOROOT' does not match runtime.GOROOT:
                go env: /nix/store/pc8lwdfhcljkmmmjnwdanfhp7bqj4lh3-go-1.15.10/share/go
                GOROOT: go
--- FAIL: TestGobind (0.10s)
    --- FAIL: TestGobind/GOPATH (0.09s)
    --- FAIL: TestGobind/Modules (0.01s)
=== RUN   TestDocs
=== RUN   TestDocs/GOPATH
    gobind_test.go:151: go tool not available: 'go env GOROOT' does not match runtime.GOROOT:
                go env: /nix/store/pc8lwdfhcljkmmmjnwdanfhp7bqj4lh3-go-1.15.10/share/go
                GOROOT: go
=== RUN   TestDocs/Modules
    gobind_test.go:151: go tool not available: 'go env GOROOT' does not match runtime.GOROOT:
                go env: /nix/store/pc8lwdfhcljkmmmjnwdanfhp7bqj4lh3-go-1.15.10/share/go
                GOROOT: go
--- FAIL: TestDocs (0.10s)
    --- FAIL: TestDocs/GOPATH (0.09s)
    --- FAIL: TestDocs/Modules (0.01s)
FAIL
FAIL    golang.org/x/mobile/cmd/gobind  0.589s
FAIL
```
What's the advantage of `buildGoModule` over `buildGoPackage`?
