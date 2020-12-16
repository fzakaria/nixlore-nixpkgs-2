From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-when-merged: init at 1.2.0
Date: Wed, 16 Dec 2020 16:28:16 +0000
Message-ID: <107012.rc544440478@nixpkgs.nixlore.dev>
In-Reply-To: <107012.rc544353184@nixpkgs.nixlore.dev>
References: <107012@nixpkgs.nixlore.dev> <107012.rc544353184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107012#discussion_r544440478
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix b/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "git-when-merged";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mhagger";
> +    repo = pname;
> +    rev = version;

arghhhh. It's not the first time I get bitten by that: I make changes and the new package still works. I just forgot that the src SHA hasn't change and that I can introduce as many bugs as I want :-(.

Thank you so much for catching that. How is it possible that the CI didn't detect the bug either? Is it because it uses the same /nix/store to build the PR several times?
