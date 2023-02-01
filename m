From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable NixOS installer for powerpc64le
Date: Wed, 01 Feb 2023 06:53:25 +0000
Message-ID: <192672.rc1092824510@nixpkgs.nixlore.dev>
In-Reply-To: <192672@nixpkgs.nixlore.dev>
References: <192672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192672#discussion_r1092824510
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -110,7 +110,10 @@ stdenv.mkDerivation rec {
>  
>    # FIXME x86_64-darwin:
>    # https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1352768690
> -  doCheck = with stdenv; !(hostPlatform.isi686 || isDarwin && isx86_64);
> +  doCheck = with stdenv; !(hostPlatform.isi686 || isDarwin && isx86_64)
> +                         # the following line can be deleted once #209139 is merged to
> +                         # staging and staging is merged to master.
> +                         && !hostPlatform.isPower64;

https://nixpk.gs/pr-tracker.html?pr=209139

```suggestion
  doCheck = with stdenv; !(hostPlatform.isi686 || isDarwin && isx86_64);
```
