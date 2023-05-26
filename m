From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Fri, 26 May 2023 17:21:16 +0000
Message-ID: <234097.rc1207109030@nixpkgs.nixlore.dev>
In-Reply-To: <234097.rc1206400007@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.rc1206400007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1207109030
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -136,10 +142,15 @@ let
> [...]
>    };
>  
>  in
> +# All of the requested config.cudaCapabilities *must* be in supportedCapabilities.
> +assert asserts.assertMsg
> +  (unsupportedCapabilities == [ ])
> +  ("CUDA version ${cudaVersion} does not support the following requested capabilities: "
> +    + strings.concatStringsSep ", " unsupportedCapabilities);

Is there any mechanism to provide a message along with `meta.broken` status? Or perhaps an option to provide a warning instead of an assert? Minimizing the number of asserts is a noble goal IMHO -- In this case I suppose there are UX tradeoffs either way
