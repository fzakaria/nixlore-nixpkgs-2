From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webrtc-audio-processing: 0.3.1 -> 1.0
Date: Sun, 07 Feb 2021 16:08:19 +0000
Message-ID: <112293.rc571639906@nixpkgs.nixlore.dev>
In-Reply-To: <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev> <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293#discussion_r571639906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -1,14 +1,17 @@
> [...]
> +    sha256 = "0vwkw5xw8l37f5vbzbkipjsf03r7b8nnrfbfbhab8bkvf79306j4";
>    };
>  
> -  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
> +  propagatedBuildInputs = [ abseil-cpp ];
> +  buildInputs = [ meson ninja ] ++
> +    lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks;
> +      [ ApplicationServices ]);

```suggestion
  buildInputs = [ meson ninja ]
    ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
```
