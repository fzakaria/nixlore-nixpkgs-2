From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: fix build by overriding abseil-cpp cxxStandard
Date: Tue, 19 Apr 2022 11:52:12 +0000
Message-ID: <169220.rc852957876@nixpkgs.nixlore.dev>
In-Reply-To: <169220.patch.7382d8d8568d@nixpkgs.nixlore.dev>
References: <169220@nixpkgs.nixlore.dev> <169220.patch.7382d8d8568d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169220#discussion_r852957876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6431,7 +6431,11 @@ with pkgs;
>  
>    google-guest-oslogin = callPackage ../tools/virtualization/google-guest-oslogin { };
>  
> -  google-cloud-cpp = callPackage ../development/libraries/google-cloud-cpp { };
> +  google-cloud-cpp = callPackage ../development/libraries/google-cloud-cpp {
> +    abseil-cpp = abseil-cpp.override {
> +      cxxStandard = "14";
> +    };

I think we should add a top-level entry for abseil-ccp-cxx-14.
