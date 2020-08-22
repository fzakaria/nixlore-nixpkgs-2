From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sat, 22 Aug 2020 06:32:44 +0000
Message-ID: <94537.rc475054257@nixpkgs.nixlore.dev>
In-Reply-To: <94537.rc472356364@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.rc472356364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r475054257
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22235,6 +22235,9 @@ in
>  
>    pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
>  
> +  wrapPyspread = libsForQt5.callPackage ../applications/misc/pyspread-app/wrap-pyspread.nix { };

@jonringer I tried for a while, but couldn't find a way to override `pkgs.pyspread-app` and change its `pythonWithDependencies` and `customInterpreterName` attributes.
How should I modify the wrapping expressions and write the override one to achieve this?
