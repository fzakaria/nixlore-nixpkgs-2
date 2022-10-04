From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 04 Oct 2022 22:19:22 +0000
Message-ID: <193336.rc987376117@nixpkgs.nixlore.dev>
In-Reply-To: <193336.rc987275072@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev> <193336.rc987275072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#discussion_r987376117
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -1,6 +1,13 @@
> [...]
>  let
>    inherit (lib) types mkOption mdDoc;
> +
> +  vmHostPlatform = hostPkgs.stdenv.buildPlatform;
> +
> +  virtualisationFeature =
> +    if vmHostPlatform.isLinux then [ "kvm" ]
> +    else if vmHostPlatform.isDarwin then [ "hvf" ]

I know some people virtualize macOS on apple hardware in order to make their build farm setup reproducible.
It seems unlikely that nested virtualization would be available on such VMs.
