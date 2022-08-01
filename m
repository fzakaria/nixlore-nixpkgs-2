From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: init at 2.23.11
Date: Mon, 01 Aug 2022 19:39:16 +0000
Message-ID: <184327.rc934854178@nixpkgs.nixlore.dev>
In-Reply-To: <184327.patch.4b82b992a6e6@nixpkgs.nixlore.dev>
References: <184327@nixpkgs.nixlore.dev> <184327.patch.4b82b992a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184327#discussion_r934854178
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34952,6 +34952,8 @@ with pkgs;
>  
>    lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };
>  
> +  lilypond-unstable = callPackage ../misc/lilypond/unstable.nix { };

Do we want to be specific to avoid issues in the future if `guile` points to e.g. `guile_3_0`?
```suggestion
  lilypond-unstable = callPackage ../misc/lilypond/unstable.nix {
    guile = guile_2_2;
  };
```
