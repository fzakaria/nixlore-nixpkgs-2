From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.11.0 -> 5.11.1
Date: Tue, 27 Jun 2023 09:52:11 +0000
Message-ID: <239529.rc1243464287@nixpkgs.nixlore.dev>
In-Reply-To: <239529.rc1242593328@nixpkgs.nixlore.dev>
References: <239529@nixpkgs.nixlore.dev> <239529.rc1242593328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239529#discussion_r1243464287
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
>      owner = "paraview";
>      repo = "paraview";
>      rev = "v${version}";
> -    sha256 = "sha256-WvkKGl5lG+apX6m4ULVZZVtDsSUjEVXe/seh95b+LmI=";
> +    sha256 = "sha256-LatNHfiAqB2kqzERRnYae0WIXBb4nXQ79Be4kuh8NFQ=";

Indeed, there has been a significant push within the PR community for maintainers to transition from `sha256` to simply using `hash`. 

At present, there are no definitive rules or guidelines outlining how to write a derivation. Consequently, both notations are considered acceptable and functionally equivalent. If the proposed changes hadn't been implemented, I would have approved this PR in a matter of days anyway.

Now from a personal point of view, given the variety of potential hashing algorithms, it's not necessary to duplicate twice `sha256` in the line. This redundancy can be avoided by using `hash` instead with a SRI hash (https://www.w3.org/TR/SRI/).

Anyway, I'm glad you fixed it, I keep an eye on the PR and merge the PR once tests passed.
