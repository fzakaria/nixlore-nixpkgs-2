From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Wed, 11 Nov 2020 05:46:23 +0000
Message-ID: <103061.rc521126332@nixpkgs.nixlore.dev>
In-Reply-To: <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r521126332
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -87,6 +87,26 @@ runTests {
>      expected = true;
>    };
>  
> +  testComposeExtensionss0 = {
> +    expr = let obj = makeExtensible (self: { foo = true; });
> +               emptyComposition = composeExtensionss [];

I think these tests need to be changed to use `composeManyExtensions` now.
