From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 15 Jan 2023 15:17:38 +0000
Message-ID: <204303.c1383177924@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383177924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   bar = darwin.apple_sdk.callPackage ../foo/bar { };
> ```

I believe this is, strong words follow, madness. Why should I call a specific function hidden inside the Darwin subset in order to build non-Darwin stuff?

Yes, "this function will delegate to normal callPackage when building nonDarwin", but still it is not something well enginneered. This is hacky.

> ```nix
>   bar = callPackageWith [ darwin.apple_sdk.frameworks xorg ] ../foo/bar { };
> ```
> 
> and then the derivation could reference both Darwin frameworks and xorg packages in its args.
> 
> What do you think?

Way better! +1 for this.
