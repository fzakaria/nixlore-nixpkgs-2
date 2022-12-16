From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: add support for Scala 3.2
Date: Fri, 16 Dec 2022 18:40:31 +0000
Message-ID: <204141.rc1051047198@nixpkgs.nixlore.dev>
In-Reply-To: <204141.rc1050632992@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev> <204141.rc1050632992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141#discussion_r1051047198
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2456,8 +2456,9 @@ with pkgs;
>  
>    inherit (callPackages ../development/tools/ammonite {})
>      ammonite_2_12
> -    ammonite_2_13;
> -  ammonite = if scala == scala_2_12 then ammonite_2_12 else ammonite_2_13;
> +    ammonite_2_13
> +    ammonite_3_2;
> +  ammonite = if scala == scala_2_13 then ammonite_2_13 else ammonite_3_2;

I think we should not change the current version of Scala in this current PR, which focus on adding a new version of ammonite supporting Scala 3.

Apart from that, the changeset looks good to me, and I checked that we have the correct version of ammonite and Scala with each of the derivations.
