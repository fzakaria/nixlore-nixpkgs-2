From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:08:12 +0000
Message-ID: <218265.rc1119472034@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119472034
X-GitHub-Login: SomeoneSerge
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

Would be more interesting to test `[ "8.6" "7.5" ]`. Should this preserve the order? Should this print a warning?
