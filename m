From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Fri, 08 Jan 2021 10:53:56 +0000
Message-ID: <95903.c756691213@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-756691213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I could easily make the [trunk jobset](https://hydra.nixos.org/jobset/nixpkgs/trunk) include this platform, but it probably doesn't make much sense until someone says that the builds aren't _completely_ broken (I don't know and can't test except through Hydra.nixos.org).  EDIT: I see it won't even evaluate ATM due to missing `stdenv` definition.

I expect we eventually aim simply for
```diff
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -14 +14 @@
-, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
+, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
```
(without need to change this jobset's configuration)
