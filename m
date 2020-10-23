From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.20.0 -> 0.20.2 (CVE-2020-15365 CVE-2020-15503 CVE-2020-24890)
Date: Fri, 23 Oct 2020 23:42:55 +0000
Message-ID: <101508.rc511198802@nixpkgs.nixlore.dev>
In-Reply-To: <101508.patch.0594e27df323@nixpkgs.nixlore.dev>
References: <101508@nixpkgs.nixlore.dev> <101508.patch.0594e27df323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101508#discussion_r511198802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
> @@ -1,19 +1,23 @@
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +
> +  enableParallelBuilding = true;
>  
>    meta = {
>      description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";

```suggestion
  meta = with stdenv.lib; {
    description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";
    homepage = "https://www.libraw.org/";
    license = licenses.gpl2Plus;
    platforms = platforms.unix;
```

GitHub didn't allow me to include the other three lines...
