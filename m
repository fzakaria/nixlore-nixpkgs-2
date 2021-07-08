From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Thu, 08 Jul 2021 15:02:53 +0000
Message-ID: <129503.rc666278430@nixpkgs.nixlore.dev>
In-Reply-To: <129503.rc666052872@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev> <129503.rc666052872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#discussion_r666278430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -269,6 +285,11 @@ buildStdenv.mkDerivation ({
> [...]
>      configureFlagsArray+=("--with-google-location-service-api-keyfile=$TMPDIR/ga")
>      configureFlagsArray+=("--with-google-safebrowsing-api-keyfile=$TMPDIR/ga")
> +  '') + (lib.optionalString (ltoSupport && pgoSupport) ''
> +    configureFlagsArray+=("--enable-lto=cross")
> +    configureFlagsArray+=("--enable-profile-use=cross")
> +    configureFlagsArray+=("--with-pgo-jarlog=${pgo}/en-US.log")
> +    configureFlagsArray+=("--with-pgo-profile-path=${pgo}/merged.profdata")
>    '') + ''

```suggestion
  '') + lib.optionalString (ltoSupport && pgoSupport) ''
    configureFlagsArray+=(
      "--enable-lto=cross"
      "--enable-profile-use=cross"
      "--with-pgo-jarlog=${pgo}/en-US.log"
      "--with-pgo-profile-path=${pgo}/merged.profdata"
    )
  '' + ''
```
