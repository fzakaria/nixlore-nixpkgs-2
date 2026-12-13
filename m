From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] syncyomi: 1.1.8 -> 1.9.1
Date: Sun, 13 Dec 2026 15:47:56 +0000
Message-ID: <601881.rc4904881787@nixpkgs.nixlore.dev>
In-Reply-To: <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev> <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881#discussion_r4904881787
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213154756.1zPu5uOKjlgBzdtu7-s9q6BCkLImbY5zTl_-aGRhUj4@z>

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -6,79 +6,29 @@
> [...]
>  
>    preConfigure = ''
> -    cp -r $web/* web/dist
> +    mkdir -p web/dist
> +    cp -r ${finalAttrs.passthru.web}/* web/dist
>    '';
>  
>    nativeCheckInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libredirect.hook ];

Can you also changes the platform checks on the GO side to using `stdenv` from `stdenvNoCC`? since `buildGoModule` is bulided with `stdenv`, we should use `stdenv` for `hostPlatform`
