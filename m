From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davix: fix src
Date: Wed, 18 Nov 2020 22:46:28 +0000
Message-ID: <104167.rc526474267@nixpkgs.nixlore.dev>
In-Reply-To: <104167.patch.eecd658af06a@nixpkgs.nixlore.dev>
References: <104167@nixpkgs.nixlore.dev> <104167.patch.eecd658af06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104167#discussion_r526474267
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/davix/default.nix b/pkgs/tools/networking/davix/default.nix
> @@ -6,11 +6,11 @@ stdenv.mkDerivation rec {
> [...]
> -  # supposedly fixed in the next release
> -  # https://github.com/cern-fts/davix/issues/40
> +  # using the url below since the github release page states
> +  # "please ignore the GitHub-generated tarballs, as they are incomplete"
> +  # https://github.com/cern-fts/davix/releases/tag/R_0_7_6
>    src = fetchurl {
> -    url = "http://grid-deployment.web.cern.ch/grid-deployment/dms/lcgutil/tar/davix/${version}/davix-${version}.tar.gz";
> +    url = "https://github.com/cern-fts/davix/releases/download/R_0_7_6/davix-0.7.6.tar.gz";

```suggestion
    url = "https://github.com/cern-fts/${pname}/releases/download/R_${stdenv.lib.replaceStrings ["."] ["_"] version}/${pname}-${version}.tar.gz";
```
