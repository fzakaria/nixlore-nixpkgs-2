From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Mon, 27 Sep 2021 17:51:34 +0000
Message-ID: <137553.rc716916285@nixpkgs.nixlore.dev>
In-Reply-To: <137553.patch.a6448ad36e05@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev> <137553.patch.a6448ad36e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#discussion_r716916285
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cutensor/default.nix b/pkgs/development/libraries/science/math/cutensor/default.nix
> @@ -5,12 +5,12 @@
>  
>  rec {
>    cutensor_cudatoolkit_10_1 = callPackage ./generic.nix rec {

Cutensor 1.3 dropped support for cudatoolkit 10.1 so this doesn't build. Let's:

* keep the cutensor_cudatoolkit_10_1 definition as-is so it still builds
* put the update to 1.3 in cutensor_cudatoolkit_10_2
