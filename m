From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 18:18:55 +0000
Message-ID: <222142.rc1143825349@nixpkgs.nixlore.dev>
In-Reply-To: <222142.rc1143072390@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.rc1143072390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143825349
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/lmtx.nix b/pkgs/tools/typesetting/tex/texlive/lmtx.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "texlive-luametatex.bin";
> +  version = "2.10.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "contextgarden";
> +    repo = "luametatex";
> +    # no tags

This should also be added to UPGRADING.md. What I did is run `./luametatex --version` on the binary from tlnet and search the commit with the matching version in the repository.

Unfortunately this mostly negates your efforts of reducing the number of hardcoded version numbers :-(
