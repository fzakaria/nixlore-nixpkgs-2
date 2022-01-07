From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: Change default arguments
Date: Fri, 07 Jan 2022 12:46:12 +0000
Message-ID: <153782.rc780241740@nixpkgs.nixlore.dev>
In-Reply-To: <153782.rc780226705@nixpkgs.nixlore.dev>
References: <153782@nixpkgs.nixlore.dev> <153782.rc780226705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153782#discussion_r780241740
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -33,15 +33,16 @@ let
>      sha256 = pinData.uiSha256;
>    };
>  in
> -mkYarnPackage {
> +mkYarnPackage rec {

> resulting in unused environment variables in the builder

This is not the case here, all variables are in used by the called function. Furthermore, this is a problem of `mkDerivation` and not of recursive attrsets.

Most of the `mkYarnPackage` calls are already recursive attrsets, I'm not sure if one more or less matters that much. But I can put the `src` in a let binding if you want.
