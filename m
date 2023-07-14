From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 11:25:45 +0000
Message-ID: <242681.rc1263623792@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1263433507@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1263433507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263623792
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "gi-crystal";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hugopl";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

This is a constant back and forth, depending on the reviewer…

Some sub-ecosystems already have agreed on enforcing `refs/tags/*`, others are doing it randomly.

In my opinion we should agree on a treewide policy to keep (and add where its missing!) `refs/tags/` ASAP. But this discussion is not to be held in this PR.
