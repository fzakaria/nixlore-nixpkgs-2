From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Wed, 20 Apr 2022 18:18:59 +0000
Message-ID: <169232.rc854427280@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852960854@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852960854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r854427280
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

> If I am in a hurry I usually tend to more easily ignore darwin failures.

If you care about Darwin, I think you shouldn't. Any change is a possible breakage, so the only way to ensure that nothing is breaking is at least leaving the CI to run until it finishes.

If you don't care, it is fine. But I don't think that having non conditional patches will help this that much, specially in one package that probably nobody cares. I (as the maintainer) particularly prefer that this package was updated even if the Darwin build was broken (for example, via @r-ryantm bot), because I don't have another way to be notified about packages updates otherwise.

> You can chat me up on matrix if you like.

Was going to send you a Matrix message but I don't know your handle.
