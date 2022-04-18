From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Mon, 18 Apr 2022 10:58:15 +0000
Message-ID: <169051.rc852042093@nixpkgs.nixlore.dev>
In-Reply-To: <169051.rc851822056@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev> <169051.rc851822056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#discussion_r852042093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -37,6 +37,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-G4wL5DDbX0FqaA4cnOlVLZ25ObN8dNsRtxyas29tpDA=";
>    };
>  
> +  postPatch = ''

I think it's generally best to have attributes defined in the approximate order of the phases, so patch-related attributes come after `src`. When rebasing this to staging I originally didn't even spot that there was already a `postPatch` down there.
