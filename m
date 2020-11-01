From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-app-engine-go-sdk,google-cloud-sdk,google-compute-engine: Refactor to python3
Date: Sun, 01 Nov 2020 16:06:04 +0000
Message-ID: <102284.rc515639670@nixpkgs.nixlore.dev>
In-Reply-To: <102284.patch.0083b0744d91@nixpkgs.nixlore.dev>
References: <102284@nixpkgs.nixlore.dev> <102284.patch.0083b0744d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102284#discussion_r515639670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4231,14 +4231,16 @@ in
> [...]
>    google-cloud-sdk-gce = google-cloud-sdk.override { with-gce = true; };
>  
>    google-fonts = callPackage ../data/fonts/google-fonts { };
>  
>    google-clasp = callPackage ../development/misc/google-clasp { };
>  
> -  google-compute-engine = python2.pkgs.google-compute-engine;
> +  google-compute-engine = python3.pkgs.google-compute-engine;

```suggestion
  google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
```
