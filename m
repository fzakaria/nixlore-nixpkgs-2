From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookatme: init at 2.3.2
Date: Mon, 04 Apr 2022 08:47:30 +0000
Message-ID: <158323.rc841503162@nixpkgs.nixlore.dev>
In-Reply-To: <158323.rc802702862@nixpkgs.nixlore.dev>
References: <158323@nixpkgs.nixlore.dev> <158323.rc802702862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158323#discussion_r841503162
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

The lookatme project doesn't seem to have made any movement in a long time.

The preferred solution would be to update lookatme. We can then package it with the patch file from the PR until that's merged in.

You could try maintain a copy of click v7 just for use by lookatme in nixpkgs but at some point we do cull old versions of software.

I think you'll need to review if lookatme is important enough for you to put in the effort to make this PR bumping to click v8.
It might even come down to you forking the project and maintaining it yourself since the main dev doesn't look active in any projects anymore
