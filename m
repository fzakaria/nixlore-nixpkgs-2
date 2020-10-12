From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.google_cloud_asset: fix build, 2.0.0 -> 2.1.0
Date: Mon, 12 Oct 2020 17:46:52 +0000
Message-ID: <100009.rc503444928@nixpkgs.nixlore.dev>
In-Reply-To: <100009.rc501477946@nixpkgs.nixlore.dev>
References: <100009@nixpkgs.nixlore.dev> <100009.rc501477946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100009#discussion_r503444928
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2456,6 +2458,8 @@ in {
>  
>    google_cloud_monitoring = callPackage ../development/python-modules/google_cloud_monitoring { };
>  
> +  google_cloud_org_policy = callPackage ../development/python-modules/google_cloud_org_policy { };

the directory name should match (our update-python-libraries script makes this assumption):
```
google-cloud-org-policy = callPackage ../development/python-modules/google-cloud-org-policy { };
```

the `pname` inside the expression can differ
