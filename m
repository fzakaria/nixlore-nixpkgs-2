From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 11 Sep 2023 15:34:21 +0000
Message-ID: <225601.rc1321735511@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc1320741506@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc1320741506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r1321735511
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -1,695 +1,434 @@
>  { config, lib, pkgs, ... }:
>  
>  with lib;

@AndersonTorres

* (1) IMHO prior to this point, `lib` is already cached while evaluating other things in `nixpkgs`, so this shouldn't take longer than querying a hashmap.

* (2,3) Sorry, I really don't think that explicit reinheritance of `lib`'s prelude can resolve anything, apart from being a hassle (in the context of a not so complicated module, and considering that `lib`'s prelude is the only global import there). There are 33 functions and 1 attrset accessed using `with lib;` to be precise.

* (4) `lib.mdDoc` was inserted tree-wide with little awareness of specifics of the module while migrating from plaintext. But even otherwise, attributes in the `lib`'s prelude are usually have distinct names (and signatures), so I don't think a real collision could take place unnoticed.

Btw, what is wrong with the blank line at the end of the file?
