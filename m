From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Tue, 30 May 2023 19:57:21 +0000
Message-ID: <234097.rc1210760106@nixpkgs.nixlore.dev>
In-Reply-To: <234097.rc1206400007@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.rc1206400007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1210760106
X-GitHub-Login: SomeoneSerge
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

Interesting! I don't see any other packages doing that, and I'm not 100% certain if this is consistent with the "no warnings from top-level attributes" policy (let's see if ofborg complains)
