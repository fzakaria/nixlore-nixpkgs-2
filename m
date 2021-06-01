From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 13:31:52 +0000
Message-ID: <123287.rc643106035@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643106035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_PRESET=everything"
> +    "-DISTR_TAG=Nixpkgs"
> +    "-DENGINE_BUILDTAG=${version}+Nixpkgs"
> +    "../src"
> +  ] ++ lib.optionals debugging [ "-DCMAKE_BUILD_TYPE=Debug" ];
> +
> +  hardeningDisable = [ "format" ] ++ lib.optionals debugging [ "fortify" ];

```suggestion
  hardeningDisable = [ "format" ]
    ++ lib.optionals debugging [ "fortify" ];
```
