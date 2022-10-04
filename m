From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmpc.libmpd: rename name to pname&version
Date: Tue, 04 Oct 2022 13:40:48 +0000
Message-ID: <193572.rc986881666@nixpkgs.nixlore.dev>
In-Reply-To: <193572.patch.b368d66d752e@nixpkgs.nixlore.dev>
References: <193572@nixpkgs.nixlore.dev> <193572.patch.b368d66d752e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193572#discussion_r986881666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
> @@ -24,9 +24,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    libmpd = stdenv.mkDerivation {
> -    name = "libmpd-11.8.17";
> +    pname = "libmpd";
> +    version = "11.8.17";
>      src = fetchurl {
> -      url = "http://download.sarine.nl/Programs/gmpc/11.8/libmpd-11.8.17.tar.gz";
> +      url = "http://download.sarine.nl/Programs/gmpc/11.8/${pname}-${version}.tar.gz";

```suggestion
      url = "https://download.sarine.nl//Programs/gmpc/${lib.versions.majorMinor version}/libmpd-${version}.tar.gz";
```
