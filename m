From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Fri, 29 Apr 2022 02:14:06 +0000
Message-ID: <170566.rc861422649@nixpkgs.nixlore.dev>
In-Reply-To: <170566.rc861420680@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev> <170566.rc861420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#discussion_r861422649
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildGoModule, fetchFromGitHub, testers, runitor }:

I think the preferred way is to use `testers.testVersion` now.

There was a tree-wide search-and-replace recently: f1c7f19e49190cf58041908f9c194431e2513688

...and these are the current stats:
```
nixpkgs% rg -l '= testers.testVersion' pkgs | wc -l
62
nixpkgs% rg -l '= testVersion' pkgs | wc -l
5
```
