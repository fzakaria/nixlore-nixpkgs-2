From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.65.2 -> 0.66.1, pin nodejs to 16_x
Date: Tue, 06 Sep 2022 08:34:35 +0000
Message-ID: <189868.c1237833740@nixpkgs.nixlore.dev>
In-Reply-To: <189868@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868#issuecomment-1237833740
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, good point. But wouldn't doing something like this instead be a bit cleaner? I don't see any other examples in `all-packages.nix` using overrides that way…
> 
> ```nix
> # pkgs/servers/web-apps/outline/default.nix
> { stdenv
> , lib
> , pkgs
> , fetchFromGitHub
> , makeWrapper
> , nodejs
> , yarn ? pkgs.yarn.override { inherit nodejs; }
> , yarn2nix-moretea ? pkgs.yarn2nix-moretea.override { inherit nodejs yarn; }
> }:
> ```

The problem is that we'll need to also rename input parameters, as they won't use their default `? *` values — cause they are present in supplied attrset

I've tried several other ways, and I find this the most readable/hackable)

There are several packages overriding nodejs in the top-level (open-stage-control, lemmy_ui. binaryen, etc) — but not to that extent.
