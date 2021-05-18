From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.trivial: Avoid evaluation and ${pkgs.path} dep
Date: Tue, 18 May 2021 23:14:28 +0000
Message-ID: <123597.rc634811279@nixpkgs.nixlore.dev>
In-Reply-To: <123597.patch.35406647fd02@nixpkgs.nixlore.dev>
References: <123597@nixpkgs.nixlore.dev> <123597.patch.35406647fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123597#discussion_r634811279
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeDirectReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeDirectReferencesToFile.nix
> @@ -0,0 +1,4 @@
> +{ pkgs ? import ../../../.. { config = {}; overlays = []; } }:

I know this is not the favorite way to inject packages (which would be `callPackage` etc), but this is nicer because it allows quick manual testing as well.
Cross compilation, where `callPackage` is relevant, is not a concern here.
