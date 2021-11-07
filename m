From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Sun, 07 Nov 2021 19:19:41 +0000
Message-ID: <144588.rc744303416@nixpkgs.nixlore.dev>
In-Reply-To: <144588.patch.ee9649b2a85e@nixpkgs.nixlore.dev>
References: <144588@nixpkgs.nixlore.dev> <144588.patch.ee9649b2a85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588#discussion_r744303416
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20254,10 +20254,10 @@ with pkgs;
> [...]
> -  # do not uncomment this without approval from the go CODEOWNERS
> -  #buildGo117Module = callPackage ../development/go-modules/generic {
> -  #  go = buildPackages.go_1_17;
> -  #};
> +  # That's why `buildGoModule != buildGo117Module`.
> +  buildGo117Module = callPackage ../development/go-modules/generic {
> +    go = buildPackages.go_1_17;
> +  };

Agree, this was how I understood this part, at least. Would appreciate an ACK from a Go codeowner.
