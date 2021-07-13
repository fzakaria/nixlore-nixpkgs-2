From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kimageformats: fix CVE-2021-36083
Date: Tue, 13 Jul 2021 21:12:20 +0000
Message-ID: <130115.rc669114238@nixpkgs.nixlore.dev>
In-Reply-To: <130115.patch.816bfbffb1e5@nixpkgs.nixlore.dev>
References: <130115@nixpkgs.nixlore.dev> <130115.patch.816bfbffb1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130115#discussion_r669114238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
> @@ -15,6 +15,11 @@ mkDerivation {
> [...]
> +    (fetchpatch { # included in kimageformats >= 5.82
> +      name = "CVE-2021-36083.patch";
> +      url = "https://invent.kde.org/frameworks/kimageformats/-/commit/297ed9a2fe339bfe36916b9fce628c3242e5be0f.diff";
> +      sha256 = "16axaljgaar0j5796x1mjps93y92393x8zywh3nzw7rm9w2qxzml";
> +    })
>    ];
>  
>    nativeBuildInputs = [ extra-cmake-modules ];

Can you append

```nix
  meta = with lib; {
    broken = lib.versionOlder qtbase.version "5.14";
  };
```
