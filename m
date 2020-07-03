From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 1.0.0 -> 1.1.1
Date: Fri, 03 Jul 2020 23:32:49 +0000
Message-ID: <91736.rc449719376@nixpkgs.nixlore.dev>
In-Reply-To: <91736.rc449716249@nixpkgs.nixlore.dev>
References: <91736@nixpkgs.nixlore.dev> <91736.rc449716249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91736#discussion_r449719376
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -2,26 +2,22 @@
> [...]
> +        "x86_64-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_amd64_v${version}.zip";
> +      }.${stdenv.hostPlatform.system};
> +      sha256 = {
> +        "i686-linux" = "1andl3ripkcg4jhwdkd4b39c9aaxqpx9wzq21pysn6rlyy4hfcb0";
> +        "x86_64-linux" = "0qj5v8psqyp0sra0pvzkwjpm28kx3bgg36y37wklb6zl2ngpxm5g";
> +      }.${stdenv.hostPlatform.system};
> +      stripRoot = false;
> +    } else fetchurl {

I thought it looked a bit off, as nix would throw an error before that would run. The specified `meta.platforms` include all platforms which are supported already, and I'm fairly sure nix would error out if the system doesn't match one of those.
