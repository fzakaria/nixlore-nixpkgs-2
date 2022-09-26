From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Mon, 26 Sep 2022 01:36:20 +0000
Message-ID: <186899.rc979499538@nixpkgs.nixlore.dev>
In-Reply-To: <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev> <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#discussion_r979499538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
> @@ -74,23 +74,29 @@ stdenv.mkDerivation rec {
>      + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
>        (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
>  
> -  phases = "unpackPhase installPhase fixupPhase";

I believe that in such cases the `dont<phase>=true` should be set.
