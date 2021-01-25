From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: propagate fmt
Date: Mon, 25 Jan 2021 00:38:43 +0000
Message-ID: <110730.rc563410982@nixpkgs.nixlore.dev>
In-Reply-To: <110730.patch.03ef0aae0a16@nixpkgs.nixlore.dev>
References: <110730@nixpkgs.nixlore.dev> <110730.patch.03ef0aae0a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110730#discussion_r563410982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
> @@ -14,7 +14,9 @@ let
>        };
> 
>        nativeBuildInputs = [ cmake ];
> -      buildInputs = [ fmt ];
> +      # spdlog <1.3 uses a bundled version of fmt
> +      propagatedBuildInputs =
> +        lib.optional (lib.versionAtLeast version "1.3") fmt;

```suggestion
      propagatedBuildInputs = lib.optional (lib.versionAtLeast version "1.3") fmt;
```
