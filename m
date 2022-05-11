From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libde265: fix CVE-2022-1253
Date: Wed, 11 May 2022 14:44:51 +0000
Message-ID: <172536.rc870404540@nixpkgs.nixlore.dev>
In-Reply-To: <172536.patch.0bc6dafb12b7@nixpkgs.nixlore.dev>
References: <172536@nixpkgs.nixlore.dev> <172536.patch.0bc6dafb12b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172536#discussion_r870404540
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libde265/default.nix b/pkgs/development/libraries/libde265/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1dzflqbk248lz5ws0ni5acmf32b3rmnq5gsfaz7691qqjxkl1zml";
>    };
>  
> +  patches = [
> +    # CVE-2022-1253
> +    (fetchpatch {
> +      url = "https://github.com/strukturag/libde265/commit/8e89fe0e175d2870c39486fdd09250b230ec10b8.patch";

```suggestion
    (fetchpatch {
      name = "CVE-2022-1253.patch"
      url = "https://github.com/strukturag/libde265/commit/8e89fe0e175d2870c39486fdd09250b230ec10b8.patch";
```

I believe this will allow vulnix to detect the patch and prevent this from showing up in the next roundup.
