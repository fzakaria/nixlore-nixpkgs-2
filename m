From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Mon, 28 Mar 2022 23:05:18 +0000
Message-ID: <166151.rc836922194@nixpkgs.nixlore.dev>
In-Reply-To: <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev> <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#discussion_r836922194
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -15,6 +15,10 @@ in
>  , excludes ? []
>  , includes ? []
>  , revert ? false
> +, throwBool ? false

not sure that communicates well what this argument does. would go for something like `validIf ? true` to make that part of a fetchpatch call easier to understand, but that doesn't really explain the "throw unless validIf" either. `throwUnless` maybe? not sure.
