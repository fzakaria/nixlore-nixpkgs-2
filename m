From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: add support for Scala 3.2
Date: Fri, 16 Dec 2022 11:19:01 +0000
Message-ID: <204141.rc1050632992@nixpkgs.nixlore.dev>
In-Reply-To: <204141.patch.ca06d5f3539d@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev> <204141.patch.ca06d5f3539d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141#discussion_r1050632992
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

If scala version is `scala_2_12` for example, ammonite would be `ammonite_3_2` instead of `ammonite_2_12`, which I think is counter-intuitive.

I found the following supported versions of Scala in `all-packages`:

- scala_2_10
- scala_2_11
- scala_2_12
- scala_2_13
- scala_3

We could support a version of ammonite for each version of Scala, but I am not certain if it’s worth the hassle, and this could get de-synchronized in case a new version of Scala is out.

- Should `ammonite_2_12` still be supported ? What about dropping support for `ammonite_2_12` ?

- I also don’t know if it’s worth linking Scala version like this in ammonite, because the link is not so strong. Currently, having `scala = scala_2_11`, ammonite would be `ammonite_3_2`. We could consider using the last version by default: `ammonite = ammonite_3_2`.
