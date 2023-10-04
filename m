From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.celery-singleton: enable redis tests
Date: Wed, 04 Oct 2023 19:51:59 +0000
Message-ID: <259045.rc1346386112@nixpkgs.nixlore.dev>
In-Reply-To: <259045.rc1346375036@nixpkgs.nixlore.dev>
References: <259045@nixpkgs.nixlore.dev> <259045.rc1346375036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259045#discussion_r1346386112
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, pkgs

Importing `pkgs` is very problematic because it prevents the overrideability, I'd say pass `redisServer` from the callPackage invocation.
