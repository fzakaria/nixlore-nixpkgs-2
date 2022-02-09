From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookatme: init at 2.3.2
Date: Wed, 09 Feb 2022 14:12:44 +0000
Message-ID: <158323.rc802702862@nixpkgs.nixlore.dev>
In-Reply-To: <158323.patch.6f2cabd82c82@nixpkgs.nixlore.dev>
References: <158323@nixpkgs.nixlore.dev> <158323.patch.6f2cabd82c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158323#discussion_r802702862
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lookatme/default.nix b/pkgs/tools/misc/lookatme/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      self = py;
> +      # use click 7
> +      click = self.callPackage ../../../development/python2-modules/click/default.nix { };

@AmeerTaweel first, welcome. :rocket:  Secondly, one thing to note is we're getting rid of python 2 (https://github.com/NixOS/nixpkgs/issues/148779) so i'd either:

create a click package that's v7 using python 3 (this might help: https://github.com/NixOS/nixpkgs/blob/6bdc4f3fe2ba3ed340b84b3b715013e07937c892/pkgs/development/python-modules/click/default.nix#L5)

or you'd need to update lookatme upstream to use click v8. Click v8 came out 2021-05-11 so it's probably about time :sweat_smile:
