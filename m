From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Fri, 13 Aug 2021 10:21:21 +0000
Message-ID: <130116.rc688407837@nixpkgs.nixlore.dev>
In-Reply-To: <130116.rc688399572@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev> <130116.rc688399572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#discussion_r688407837
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -0,0 +1,66 @@
> [...]
> +      maintainers = with maintainers; [ eelco lovesegfault pierron vcunat ];
> +      platforms = platforms.unix;
> +      badPlatforms = platforms.darwin;
> +      broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
> +                                             # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
> +      license = licenses.mpl20;
> +    };
> +    updateScript = callPackage ./update.nix {

I will take care of it!
