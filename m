From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:56:38 +0000
Message-ID: <169005.rc851702879@nixpkgs.nixlore.dev>
In-Reply-To: <169005.rc851700209@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.rc851700209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851702879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -160,5 +160,5 @@ stdenvNoCC.mkDerivation {
>    '';
>  
>    inherit meta;
> -  inherit passthru;
> +  passthru = { inherit url; } // passthru;

Most other fetchers like fetchFromGitHub do similar things and the performance difference is negligible. You can already pass it through like ``fetchurl rec { passthru.url = url; }`` which is IMO a bit useless without a good default. Definitely changes nothing about how fetchurl works. Extracting it into another PR just creates overhead.
