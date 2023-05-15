From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 13:35:41 +0000
Message-ID: <231940.rc1193848693@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193848693
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/tests.nix b/pkgs/top-level/module/tests.nix
> @@ -0,0 +1,115 @@
> [...]
> +{ pkgs }:
> +let pkgs_ = pkgs;
> +in
> +let pkgs = throw "You probably didn't mean to use pkgs, but rather use a more specific pkgs variable in this test.";
> +
> +    inherit (pkgs_) lib emptyFile;
> +    inherit (lib) evalModules;
> +in

Now that the code is written, we know what is needed :)
```suggestion
{ lib, emptyFile }:
```
