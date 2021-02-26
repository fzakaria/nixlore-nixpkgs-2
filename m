From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Fri, 26 Feb 2021 17:06:31 +0000
Message-ID: <114449.rc583786397@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.23a2a5dbcebb@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.23a2a5dbcebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r583786397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -57,7 +58,9 @@ gccStdenv.mkDerivation rec {
> [...]
>      # "--enable-inline-jumps"
>      # "--enable-char-size=1" # default is 4
> -  ] ++
> +    #--enable-debug # Nope: enables plenty of good stuff, but also the costly console.log
> +  ] ++ gambit-params.extraOptions
> +    ++
>      # due not enable poll on darwin due to https://github.com/gambit/gambit/issues/498
>      lib.optional (!gccStdenv.isDarwin) "--enable-poll";

```suggestion
    # due not enable poll on darwin due to https://github.com/gambit/gambit/issues/498
    ++ lib.optional (!gccStdenv.isDarwin) "--enable-poll";
```
