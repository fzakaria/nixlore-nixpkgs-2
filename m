From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Wed, 10 Mar 2021 19:23:02 +0000
Message-ID: <115768.rc591804743@nixpkgs.nixlore.dev>
In-Reply-To: <115768.patch.e3c1c3b35b4c@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev> <115768.patch.e3c1c3b35b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#discussion_r591804743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -8,6 +8,14 @@
> [...]
> +, # The distributed version of CUDNN includes both dynamically liked .so files,
> +  # as well as statically linked .a files.  However, CUDNN is quite large
> +  # (multiple gigabytes), so you can save some space in your nix store by
> +  # removing the statically linked libraries if you are not using them.
> +  #
> +  # Setting this to true removes the statically linked .a files.
> +  # Setting this to false keeps these statically linked .a files.
> +  removeStatic ? false

```suggestion
, removeStaticFiles ? stdenv.hostPlatform.isStatic
```
