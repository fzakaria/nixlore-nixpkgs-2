From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Mon, 27 Mar 2023 17:39:12 +0000
Message-ID: <223417.rc1149591271@nixpkgs.nixlore.dev>
In-Reply-To: <223417.patch.17782d265c18@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev> <223417.patch.17782d265c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#discussion_r1149591271
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/newcomputermodern/default.nix b/pkgs/data/fonts/newcomputermodern/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "newcomputermodern";
> +  version = "4.4";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.ctan.org/fonts/newcomputermodern.zip";

This is not a stable url. Maybe use https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2022/tlnet-final/archive/newcomputermodern.doc.r66338.tar.xz (or another mirror from https://tug.org/historic/ ) instead?

newcomputermodern is also already packaged as part of texlive, so just repackaging this in a more convenient format (similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/iwona/default.nix ) is also an option.
