From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: fix build
Date: Thu, 08 Dec 2022 08:09:15 +0000
Message-ID: <204863.rc1043043557@nixpkgs.nixlore.dev>
In-Reply-To: <204863.rc1042708606@nixpkgs.nixlore.dev>
References: <204863@nixpkgs.nixlore.dev> <204863.rc1042708606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204863#discussion_r1043043557
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
> @@ -48,6 +48,11 @@ stdenv.mkDerivation rec {
>  
>    extraOutputsToLink = [ "doc" ];
>  
> +  patches = [
> +    # fix a compilation error that was added in a recent version of TypeScript
> +    ./remove-unnecessary-conditional.patch

This derivation sets `sourceRoot`, so you have to use `stripLen`:
```nix
  (fetchpatch {
    url = "https://github.com/Bionus/imgbrd-grabber/commit/21a06657831fa4026a5ac7bbd879dc7ac13cb278.patch";
    hash = "sha256-DAMk9Uvx7sqwTWLqb4Ghuh4JlLJloqrGnefMoVf5msQ=";
    stripLen = 1;
  })
```
