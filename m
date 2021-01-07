From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: unbreak
Date: Thu, 07 Jan 2021 17:08:28 +0000
Message-ID: <108689.rc553461438@nixpkgs.nixlore.dev>
In-Reply-To: <108689.patch.02e8f39c2aa2@nixpkgs.nixlore.dev>
References: <108689@nixpkgs.nixlore.dev> <108689.patch.02e8f39c2aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108689#discussion_r553461438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot.nix b/pkgs/applications/video/openshot-qt/libopenshot.nix
> @@ -19,7 +19,14 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-build-with-gcc-10.patch";
> +      url = "https://github.com/OpenShot/libopenshot/commit/13290364e7bea54164ab83d973951f2898ad9e23.diff";
> +      sha256 = "0i7rpdsr8y9dphil8yq75qbh20vfqjc2hp5ahv0ws58z9wj6ngnz";
> +    })
> +  ];
> +  postPatch = ''

```suggestion
  ];

  postPatch = ''
```
