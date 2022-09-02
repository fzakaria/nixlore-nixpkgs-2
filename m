From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Fri, 02 Sep 2022 16:46:12 +0000
Message-ID: <188296.c1235712601@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1235712601
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should take it one by one. First focus on static linking and make sure we work from dependencies towards elm compiler.

Issues has to be roughly resolved in the order from gcc -> nodejs-14_x -> elmPackages.elm.

I'm able to reproduce @ParetoOptimalDev latest error on master 715fa052ab6a688cf6700fd489b56906fe975ad5 by running:

```
# nix-build -A pkgsStatic.nodejs-14_x
```
