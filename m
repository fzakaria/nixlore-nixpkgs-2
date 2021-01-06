From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] pythonPackages.google*: Cleanups, updates, fix dependencies
Date: Wed, 06 Jan 2021 09:18:47 +0000
Message-ID: <108536.rc552456202@nixpkgs.nixlore.dev>
In-Reply-To: <108536.rc552331765@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev> <108536.rc552331765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536#discussion_r552456202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2519,7 +2519,7 @@ in {
>  
>    google-auth-oauthlib = callPackage ../development/python-modules/google-auth-oauthlib { };
>  
> -  google-cloud-access-context-manager = callPackage ../development/python-modules/google-cloud-access-context-manager { };
> +  google_cloud_access_context_manager = callPackage ../development/python-modules/google_cloud_access_context_manager { };

Going to remember that for future PRs.

Edit:

```
find pkgs/development/python-modules/* -depth -name 'google_cloud_*' -execdir bash -c 'mv -- "$1" "${1//_/-}"' bash {} \;

rg "google_cloud_" --files-with-matches | xargs sed -i "s/google_cloud_/google-cloud-/g"
```
