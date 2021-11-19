From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix eval with `nix-env -qas`
Date: Fri, 19 Nov 2021 18:38:03 +0000
Message-ID: <146403.c974313720@nixpkgs.nixlore.dev>
In-Reply-To: <146403@nixpkgs.nixlore.dev>
References: <146403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146403#issuecomment-974313720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is on master (623cfa87a2cd3e5942a24a5a54e366c7d444f5e8):

```ShellSession
$ nix-instantiate -A darwin.apple_sdk.frameworks.AppKit --system x86_64-darwin
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/zj7ska4jb7ivhwvdd6zaq5f4wdvzj2sp-apple-framework-AppKit.drv
$ nix-instantiate -A darwin.apple_sdk.frameworks.AppKit --system x86_64-linux
error: attribute '__propagatedImpureHostDeps' missing

       at /home/jtojnar/Projects/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:274:36:

          273|     AppKit = lib.overrideDerivation super.AppKit (drv: {
          274|       __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
             |                                    ^
          275|         "/System/Library/PrivateFrameworks/"
(use '--show-trace' to show detailed location information)
```
