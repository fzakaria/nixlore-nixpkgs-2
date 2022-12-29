From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Thu, 29 Dec 2022 12:26:41 +0000
Message-ID: <208196.rc1058924099@nixpkgs.nixlore.dev>
In-Reply-To: <208196.r1232451068@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.r1232451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1058924099
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb.nix b/nixos/modules/services/web-apps/kasmweb.nix
> @@ -0,0 +1,342 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

Well, that thing of abusing `with lib;` should be avoided. 

https://nix.dev/anti-patterns/language#with-attrset-expression

Yes, you will see many things like this on the whole Nixpkgs codebase, because the codebase is old and we are little by little cleaning it up.

P.S.: by removing this line, some code below will become invalid "as is". Just prefix `lib.` in the missing functions.
