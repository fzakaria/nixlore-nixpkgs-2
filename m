From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Thu, 11 Mar 2021 00:03:03 +0000
Message-ID: <115768.rc591968670@nixpkgs.nixlore.dev>
In-Reply-To: <115768.rc591804743@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev> <115768.rc591804743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#discussion_r591968670
X-GitHub-Login: cdepillabout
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

Hmm, this seems incorrect?  Why would we want to remove static libraries if our `hostPlatform` is statically linked?

Even if you meant:

```suggestion
  removeStatic ? !stdenv.hostPlatform.isStatic
```

then this could potentially still cause breakage for downstream users.  I think it is out of scope for this PR (which should cause no changes for downstream users in its current state).
