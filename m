From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: add patch to fix crashes on darwin
Date: Wed, 06 Jul 2022 08:40:02 +0000
Message-ID: <178551.rc914575573@nixpkgs.nixlore.dev>
In-Reply-To: <178551.patch.5d3bef551c67@nixpkgs.nixlore.dev>
References: <178551@nixpkgs.nixlore.dev> <178551.patch.5d3bef551c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178551#discussion_r914575573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -55,6 +55,13 @@ in stdenv.mkDerivation rec {
>    ] ++ optionals stdenv.hostPlatform.isDarwin [

This conditional should be removed to make sure the patches don't bitrot.
