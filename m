From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (4)
Date: Wed, 10 Mar 2021 19:37:22 +0000
Message-ID: <115756.rc591816269@nixpkgs.nixlore.dev>
In-Reply-To: <115756.patch.593629b7a931@nixpkgs.nixlore.dev>
References: <115756@nixpkgs.nixlore.dev> <115756.patch.593629b7a931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115756#discussion_r591816269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -11,13 +11,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoSha256 = "sha256-lhSSyJxxHc0t43xoDMtr/lSVL0xZl6poPYiyYXNvKKQ=";
>  
>    meta = with lib; {
>      description = "An RPKI Validator written in Rust";
>      homepage = "https://github.com/NLnetLabs/routinator";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ _0x4A6F ];
> -    platforms = platforms.linux;

I think we should set this to platforms.all instead.
