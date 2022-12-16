From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: add support for Scala 3.2
Date: Fri, 16 Dec 2022 19:57:59 +0000
Message-ID: <204141.rc1051109949@nixpkgs.nixlore.dev>
In-Reply-To: <204141.rc1050632992@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev> <204141.rc1050632992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141#discussion_r1051109949
X-GitHub-Login: JonathanReeve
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

I share your hesitation, but without Scala also on the latest version, it would mean that scala is version 2 (already outdated), and ammonite is version 3. So insalling `scala` and `ammonite` would mean you'd have different versions on each. So I think if it's not the right time to change `scala` to 3, then the default for `ammonite` should probably be `ammonite_2_13`. Although it still makes sense to me to have `scala` and `ammonite` both be on 3, which is where it seems to be from the official documentation. For example, for me as a Scala learner, all the books I've picked up have Scala 3 examples. So it'd be weird for another Scala beginner to install `scala` and `ammonite`, but then be unable to run any of the examples from the books.
