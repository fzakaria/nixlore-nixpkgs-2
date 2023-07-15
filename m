From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowfox: fix build
Date: Sat, 15 Jul 2023 08:13:51 +0000
Message-ID: <243591.rc1264358266@nixpkgs.nixlore.dev>
In-Reply-To: <243591.patch.e989daa65f2d@nixpkgs.nixlore.dev>
References: <243591@nixpkgs.nixlore.dev> <243591.patch.e989daa65f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243591#discussion_r1264358266
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowfox/default.nix b/pkgs/tools/networking/shadowfox/default.nix
> @@ -11,7 +11,16 @@ buildGoModule rec {
> [...]
> +    # https://github.com/arguablykomodo/shadowfox-updater/pull/70
> +    (fetchpatch {
> +      url = "https://github.com/arguablykomodo/shadowfox-updater/commit/c16be00829373e0de7de47d6fb4d4c341fc36f75.patch";
> +      hash = "sha256-buijhFLI8Sf9qBDntf689Xcpr6me+aVDoRqwSIcKKEw=";
> +    })
> +  ];
> +
> +  vendorSha256 = "sha256-3pHwyktSGxNM7mt0nPOe6uixS+bBJH9R8xqCyY6tlb0=";

```suggestion
  vendorHash = "sha256-3pHwyktSGxNM7mt0nPOe6uixS+bBJH9R8xqCyY6tlb0=";
```
