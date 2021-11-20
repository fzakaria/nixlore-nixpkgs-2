From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Sat, 20 Nov 2021 17:45:57 +0000
Message-ID: <146623.rc753697349@nixpkgs.nixlore.dev>
In-Reply-To: <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753697349
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, zeromq
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "p2pool";
> +  version = "1.3.1";
> +
> +  src = fetchgit {

For gitlab/github there are specialised fetchers that download a tarball instead of cloning the git repository (slower and not always reproducible). So, use `fetchFromGitHub` in this case.
