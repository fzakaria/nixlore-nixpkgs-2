From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 16:59:18 +0000
Message-ID: <218265.rc1123432792@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119472034@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119472034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123432792
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -102,38 +88,79 @@ let
> [...]
> +        forward = gencodeMapper "compute" [ (lists.last cudaCapabilities) ];
> +      in
> +      base ++ lib.optionals enableForwardCompat forward;
> +  };
>  
>  in
> +# A silly unit-test
> +assert (formatCapabilities { cudaCapabilities = [ "7.5" "8.6" ]; }) == {

It's my opinion that capabilities should be sorted, so I would want the order of the output to be invariant with respect to the order of the input (which should already be sorted). Although, I'd love to hear other views!
