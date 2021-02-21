From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: apply patch for CVE-2021-26937
Date: Sun, 21 Feb 2021 17:20:15 +0000
Message-ID: <113929.rc579837658@nixpkgs.nixlore.dev>
In-Reply-To: <113929.patch.c3b54877209f@nixpkgs.nixlore.dev>
References: <113929@nixpkgs.nixlore.dev> <113929.patch.c3b54877209f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113929#discussion_r579837658
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
> @@ -16,7 +16,12 @@ stdenv.mkDerivation rec {
>      "--enable-colors256"
>    ];
>  
> -  patches = lib.optional stdenv.hostPlatform.isMusl
> +  patches = [
> +    (fetchpatch {

nit, but I'd add something to the effect of

```
Patch sourced from Debians package, originating here: https://lists.gnu.org/archive/html/screen-devel/2021-02/msg00010.html
```

as a comment above the patch, as well as setting `name = "CVE-2021-26937.patch";` (this seems to be the norm for CVE patches).
