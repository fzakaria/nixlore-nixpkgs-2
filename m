From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Sat, 15 Aug 2020 07:57:30 +0000
Message-ID: <93513.rc470951725@nixpkgs.nixlore.dev>
In-Reply-To: <93513.patch.e567b21bfee3@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev> <93513.patch.e567b21bfee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#discussion_r470951725
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -257,8 +255,5 @@ let
>    });
>  in if disabled then
>    throw "${package.name} not supported for go ${go.meta.branch}"
> -else if modSha256 != null then
> -  lib.warn "modSha256 is deprecated and will be removed in the next release (20.09), use vendorSha256 instead" (

Can you convert this in a throw statement that provides instruction to use `vendorSha256` instead?
