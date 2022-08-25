From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apr: fix cross compile
Date: Thu, 25 Aug 2022 20:17:44 +0000
Message-ID: <188116.rc955382286@nixpkgs.nixlore.dev>
In-Reply-To: <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev> <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116#discussion_r955382286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
> @@ -27,6 +27,13 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # Cross fix. Patch the /dev/zero mmapable detection logic. https://bugs.gentoo.org/show_bug.cgi?id=830833
> +    (fetchpatch {
> +      url = "https://830833.bugs.gentoo.org/attachment.cgi?id=761676";
> +      name = "cross-assume-dev-zero-mmappable.patch";
> +      sha256 = "sha256-rsouJp1o7p0d+AJ5KvyhUU79vAJOcVHEuwSEKaCEGa8=";
> +    })
>    ] ++ lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];

```suggestion
  ];
```
