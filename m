From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 23 Aug 2021 06:12:18 +0000
Message-ID: <93883.c903473703@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-903473703
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to know if I understand this PR. Does the workflow for github packages look like this:

1. `generate_r_packages.R github user/repo@commit user2/repo2@commit2 ....`  
2. Move the output to overwrite `github-packages.nix`
3. Push the changes to NixOS/nixpkgs

So users wanting to update the github package set do so on a per package basis, with no bulk update of github packages for security reasons?

I frequently use overlays to bring in a package from Github, sometimes specifically the development version of a CRAN package, which needs to override the CRAN version. How would I do that?

Similar to @alexvorobiev,  I would like to see functions like `buildRpackage` exposed, so I can write things like

```nix
environment.systemPackages = [
pkgs.rstudioWrapper.override {
  packages = [
    (pkgs.buildRpackage { name="lgpr"; version="0.33.2"; sha256="14i1vf9119cypjnacy43flfzx3lsjhax5zg33h4kjsyjbfl68ngi"; depends=[MASS Rcpp bayesplot ggplot2 ggpubr rstan rstantools]; url = "https://github.com/jtimonen/lgpr"; rev = "5a25fa8a1b21a34f915461802e21f592184d6e67"; }; };)
  ]; 
];

```
