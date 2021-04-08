From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Thu, 08 Apr 2021 20:25:22 +0000
Message-ID: <118685.rc610073365@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r610073365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18486,6 +18486,8 @@ in
>      nodejs-slim = nodejs-slim-12_x;
>    };
>  
> +  materialize = callPackage ../servers/sql/materialize { };

```suggestion
  materialize = callPackage ../servers/sql/materialize {
    inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
  };
```
