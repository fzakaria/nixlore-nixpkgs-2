From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unify: init at 0.5
Date: Wed, 21 Apr 2021 16:46:57 +0000
Message-ID: <120085.rc617716663@nixpkgs.nixlore.dev>
In-Reply-To: <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
References: <120085@nixpkgs.nixlore.dev> <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120085#discussion_r617716663
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8733,6 +8733,8 @@ in {
>  
>    unifi = callPackage ../development/python-modules/unifi { };
>  
> +  unify = callPackage ../development/python-modules/unify { };

Given that you are within `python-packages.nix` the package attribute will be `python3Packages.unify`, so the commit message should start with that attribute, not just `unify`, or `untokenize`.

But as `unify` does have an entrypoint you might consider using https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function.
