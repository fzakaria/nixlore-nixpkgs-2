From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 14:16:13 +0000
Message-ID: <252047.rc1327350216@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1326634457@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1326634457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1327350216
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,17 +67,24 @@ let
> [...]
> +    sha256 = "sha256-ZpqOxwpqrFqwaR+SkEki9aZhTzsRLh9Rd1tYCC9uukk=";
>    };
>  
>    panmirrorModules = mkYarnModules rec {
>      inherit pname version;
>      packageJSON = ./package.json;
> -    yarnLock = "${src}/src/gwt/panmirror/src/editor/yarn.lock";
> +    yarnLock = ./yarn.lock;

Upstream deleted the panmirror folder, and put yarn.lock in gitignore. I think they manage that file locally, and it disappeared form the git repo. Someone (@nviets ?) placed it in the nixpkgs repo instead.
