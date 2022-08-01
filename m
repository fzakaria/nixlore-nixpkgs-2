From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: support darwin
Date: Mon, 01 Aug 2022 02:08:07 +0000
Message-ID: <183981.rc934086237@nixpkgs.nixlore.dev>
In-Reply-To: <183981.patch.6237fcac982f@nixpkgs.nixlore.dev>
References: <183981@nixpkgs.nixlore.dev> <183981.patch.6237fcac982f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183981#discussion_r934086237
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -53,7 +55,7 @@ stdenv.mkDerivation rec {
>        specialization constants, CPU/GPU parallelism and memory pooling.
>      '';
>  
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ ];
> +    platforms = platforms.linux ++ [ "aarch64-darwin" ];

vkQuake also builds and runs on x86_64-darwin.

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
