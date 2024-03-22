From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 22 Mar 2024 16:44:28 +0000
Message-ID: <219942.rc1535879310@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1535879310
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256:1a7cnr4r03mv7j0d6sji07m892ygcr7wgya4mzj5l7w2lfm6rqjn";
> +  };
> +  dontBuild = true;
> +  passthru = {
> +    tests = nixosTests.druid.default.passthru.override {
> +      druidPackage = finalAttrs.finalPackage;
> +    };
> +  };

```suggestion
  passthru.tests = nixosTests.druid.default.passthru.override {
    druidPackage = finalAttrs.finalPackage;
  };
```
[optional] remove unnecessary nesting
