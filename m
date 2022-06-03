From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Fri, 03 Jun 2022 09:04:20 +0000
Message-ID: <175785.rc888764835@nixpkgs.nixlore.dev>
In-Reply-To: <175785.patch.088b29159d2e@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev> <175785.patch.088b29159d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#discussion_r888764835
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -432,8 +432,16 @@ in
> [...]
>            gzip bzip2 xz bash coreutils diffutils findutils gawk
>            gnumake gnused gnutar gnugrep gnupatch patchelf
> -          attr acl zlib pcre libunistring libidn2;
> +          attr acl zlib pcre libunistring;
>          ${localSystem.libc} = getLibc prevStage;
> +
> +        # Hack: avoid libidn2.{bin,dev} referencing bootstrap tools.  There's a logical cycle.
> +        libidn2 = import ../../development/libraries/libidn2/hack.nix {

```suggestion
        libidn2 = import ../../development/libraries/libidn2/no-bootstrap-reference.nix {
```
