From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 04 Oct 2022 19:53:58 +0000
Message-ID: <193336.rc987275072@nixpkgs.nixlore.dev>
In-Reply-To: <193336.patch.e39a5efc4504@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev> <193336.patch.e39a5efc4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#discussion_r987275072
X-GitHub-Login: YorikSar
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

I don't think we need additional flag for this. hvf is always available on Darwin, I don't think there's any hardware platform left that doesn't support it.
On the other hand, it would be good to allow to run tests even in plain emulation. It will be slow, but will still allow to test locally.
