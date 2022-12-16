From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: add support for Scala 3.2
Date: Fri, 16 Dec 2022 17:35:36 +0000
Message-ID: <204141.rc1050999201@nixpkgs.nixlore.dev>
In-Reply-To: <204141.rc1050632992@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev> <204141.rc1050632992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141#discussion_r1050999201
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

I'm not sure if I'm doing this right, but I just added a new commit which makes `scala_3` the default for both `ammonite` and `scala`. It only made sense to do them both, if you do one of them. I'm not a Scala programmer, but I have a feeling this is likely to be controversial, as it was for Python 3. Still, everything I can find online, like [the official scala docs](https://docs.scala-lang.org/), seems to have Scala 3 as the default, so it makes sense, even though it's likely to break some things. 

Still, leaving this here to generate discussion and/or improvements on this PR.
