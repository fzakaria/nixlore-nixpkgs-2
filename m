From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 09:45:03 +0000
Message-ID: <133232.rc685052491@nixpkgs.nixlore.dev>
In-Reply-To: <133232.patch.6a0f17bca6fd@nixpkgs.nixlore.dev>
References: <133232@nixpkgs.nixlore.dev> <133232.patch.6a0f17bca6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133232#discussion_r685052491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
> @@ -8,14 +8,7 @@ let
> [...]
> -      (fetchpatch {
> -        url = "https://github.com/nodejs/node/commit/9d950a0956bf2c3dd87bacb56807f37e16a91db4.patch";
> -        sha256 = "1narhk5dqdkbndh9hg0dn5ghhgrd6gsamjqszpivmp33nl5hgsx3";
> -      })
> -    ];
> +    version = "16.6.1";
> +    sha256 = "0mz5wfhf2k1qf3d57h4r8b30izhyg93g5m9c8rljlzy6ih2ymcbr";
> +    patches = lib.optionals stdenv.isDarwin [ ./disable-darwin-v8-system-instrumentation.patch ];

```suggestion
    patches = [ ./disable-darwin-v8-system-instrumentation.patch ];
```
This shouldn't break anything I think.
