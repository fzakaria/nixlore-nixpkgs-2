From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Thu, 12 Aug 2021 09:05:19 +0000
Message-ID: <130116.rc687528373@nixpkgs.nixlore.dev>
In-Reply-To: <130116.rc670833371@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev> <130116.rc670833371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#discussion_r687528373
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -0,0 +1,63 @@
> [...]
> +      description = "A full-featured e-mail client";
> +      homepage = "https://thunderbird.net/";
> +      maintainers = with lib.maintainers; [ eelco lovesegfault pierron vcunat];
> +      platforms = lib.platforms.unix;
> +      badPlatforms = lib.platforms.darwin;
> +      broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
> +                                             # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
> +      license = lib.licenses.mpl20;

I prefer Sandro's suggestion, and you should add a space after vcunat.
