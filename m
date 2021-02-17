From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 17 Feb 2021 08:10:46 +0000
Message-ID: <113317.rc577401516@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc577248267@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc577248267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r577401516
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,16 @@
> +{ lib, bundlerApp }:
> +
> +bundlerApp {
> +  pname = "postrunner";

When using bundlerApp (see also https://nixos.org/manual/nixpkgs/stable/#sec-language-ruby), I think that a version field is not needed, as bundlerApp gets the version from the gemset.nix.
I checked other ruby apps (gollum, jekyll) and both do not have a version in ther default.nix.
This makes updating the the version easier, too.
