From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] source-han-*: install instead of ln
Date: Wed, 29 Sep 2021 20:55:19 +0000
Message-ID: <139789.rc718878015@nixpkgs.nixlore.dev>
In-Reply-To: <139789.patch.22aad26526a0@nixpkgs.nixlore.dev>
References: <139789@nixpkgs.nixlore.dev> <139789.patch.22aad26526a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139789#discussion_r718878015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +    family,
> +    description,
> +    rev,
> +    sha256,
> +    postFetch ? ''
> +      install -m444 -Dt $out/share/fonts/opentype/source-han-${family} $downloadedFile
> +    '',
> +    zip ? ""

```suggestion
  makePackage = { 
    family
    , description
    , rev
    , sha256
    ,  postFetch ? ''
        install -m444 -Dt $out/share/fonts/opentype/source-han-${family} $downloadedFile
      ''
    , zip ? ""
```
or just use nixpkgs-fmt which probably has a better idea what to do.
