From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix invalid node names detection
Date: Wed, 28 Jul 2021 20:06:07 +0000
Message-ID: <131754.rc678615715@nixpkgs.nixlore.dev>
In-Reply-To: <131754.patch.dc060ff8b2ab@nixpkgs.nixlore.dev>
References: <131754@nixpkgs.nixlore.dev> <131754.patch.dc060ff8b2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131754#discussion_r678615715
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -132,7 +132,7 @@ rec {
>  
>        invalidNodeNames = lib.filter
>          (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
> -        (builtins.attrNames nodes);

The old implementation of this check actually looks to be correct. The attribute names should be valid python identifiers, but the hostnames don't have to be. Having two kinds of names is confusing and I wouldn't be surprised if they get mixed up in one or two places.
