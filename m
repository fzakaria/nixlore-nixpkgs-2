From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: add support for Scala 3.2
Date: Fri, 16 Dec 2022 17:09:58 +0000
Message-ID: <204141.rc1050976224@nixpkgs.nixlore.dev>
In-Reply-To: <204141.rc1050632992@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev> <204141.rc1050632992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141#discussion_r1050976224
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

It couldn't hurt to support all versions of Scala that are in Nixpkgs. The only reason I didn't is that I'm a Nix novice, and couldn't figure out how to do a `case` statement, or a `elseif` statement. I guess you could do a map lookup, where the map is some mapping 

```
{"scala_2_13": "ammonite_2_13", 
 "scala_2_12": "ammonite_2_12",
...
```

And so on. I just don't know what the syntax for that would be. Feel free to suggest a method, and/or change this PR, or submit a new one.
