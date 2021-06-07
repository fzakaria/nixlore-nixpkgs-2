From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: 4.2.3 -> 4.2.7
Date: Mon, 07 Jun 2021 00:32:27 +0000
Message-ID: <125970.rc646210837@nixpkgs.nixlore.dev>
In-Reply-To: <125970.patch.f38ee1290806@nixpkgs.nixlore.dev>
References: <125970@nixpkgs.nixlore.dev> <125970.patch.f38ee1290806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125970#discussion_r646210837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -1,9 +1,10 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "fdr-4.2.3";
> -  src = fetchurl {
> -    url = "https://www.cs.ox.ac.uk/projects/fdr/downloads/fdr-3789-linux-x86_64.tar.gz";
> -    sha256 = "0n2yqichym5xdawlgk3r7yha88k7ycnx6585jfrcm7043sls1i88";
> +  pname = "fdr";
> +  version = "4.2.7";
> +  src = builtins.fetchTarball {

That is not allowed in nixpkgs, see https://gist.github.com/GrahamcOfBorg/65512c14a5db03f480c30d41f8871e03. Please switch back to fetchurl.
