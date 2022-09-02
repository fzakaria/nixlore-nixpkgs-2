From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Fri, 02 Sep 2022 16:48:15 +0000
Message-ID: <188296.c1235714279@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1235714279
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should take it one by one. First focus on static linking and make sure we work from dependencies towards elm compiler.
> 
> Issues has to be roughly resolved in the order from gcc -> nodejs-14_x -> elmPackages.elm.
> 
> I'm able to reproduce @ParetoOptimalDev latest error on master [715fa05](https://github.com/NixOS/nixpkgs/commit/715fa052ab6a688cf6700fd489b56906fe975ad5) by running:
> 
> ```
> # nix-build -A pkgsStatic.nodejs-14_x
> ```

@turboMaCk That error comes from libuv, see my other issue #189180 . Upstream has a PR in the works, but maybe we should just apply the patch to get it fixed now?
