From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Sat, 19 Mar 2022 17:33:10 +0000
Message-ID: <164621.c1073049982@nixpkgs.nixlore.dev>
In-Reply-To: <164621@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#issuecomment-1073049982
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is still going on my system, but there are no more patch related failures, so I am hopeful. I also rebased on last successful `unstable` evaluation according to hydra, hoping that requires building less stuff transitively (it is still building `webkitgtk` and its 5k C/C++ files so not sure if that attempt was successful)

I looks like `airwave` build will fail due to unrelated reason, however:

```
error: builder for '/nix/store/yhv15i75zp39qyfzrf4c03fg8h82h1cr-vstsdk368_08_11_2017_build_121.zip.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.
       > Please go to http://www.steinberg.net/en/company/developers.html to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 vstsdk368_08_11_2017_build_121.zip
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/vstsdk368_08_11_2017_build_121.zip
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/yhv15i75zp39qyfzrf4c03fg8h82h1cr-vstsdk368_08_11_2017_build_121.zip.drv'.
error: 1 dependencies of derivation '/nix/store/mvywln4rzk6kvzaidd9i58x0nv8hyyyj-vstsdk368_08_11_2017_build_121.drv' failed to build
```
