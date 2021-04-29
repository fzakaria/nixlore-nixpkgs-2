From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 21:38:09 +0000
Message-ID: <116365.rc623419993@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623365825@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623365825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623419993
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/threejs-sage.nix b/pkgs/applications/science/math/sage/threejs-sage.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "threejs-sage";
> +  version = "r122";
> +
> +  src = fetchFromGitHub {

I agree, we can and should build it from upstream sources! It was my original plan and I think I know how to do it (stealing a few tricks from the `rust-analyzer` VS Code extension package). I just didn't find the time to finish it and thought this would be a good enough stopgap given that two users complained about it (one on IRC, one in #118806) :) I'll have some more time next month to do this. But I think we would probably need to pin to a specific version of upstream threejs, since they're doing a ton of refactorings to use ES6 Modules and it would be too much of a moving target.
