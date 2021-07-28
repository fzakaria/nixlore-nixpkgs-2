From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix invalid node names detection
Date: Wed, 28 Jul 2021 20:38:21 +0000
Message-ID: <131754.rc678634980@nixpkgs.nixlore.dev>
In-Reply-To: <131754.rc678615715@nixpkgs.nixlore.dev>
References: <131754@nixpkgs.nixlore.dev> <131754.rc678615715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131754#discussion_r678634980
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -132,7 +132,7 @@ rec {
>  
>        invalidNodeNames = lib.filter
>          (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
> -        (builtins.attrNames nodes);

In a private quick back and forth on matrix we concluded the following:

- this is a cover up all the way down
- we need to better expose the [implementation error](https://github.com/NixOS/nixpkgs/compare/dbafcfca4feda411465e73921c6c43e67a60f194..169004c4868fae002c6865025e08838b201a8af7) and eventually [fix it](https://github.com/NixOS/nixpkgs/compare/169004c4868fae002c6865025e08838b201a8af7..dc060ff8b2abef52a75fede1b9ea6d35e280931f)
