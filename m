From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: 0.3.1 -> 0.3.91
Date: Tue, 24 Aug 2021 13:13:26 +0000
Message-ID: <135437.rc694837027@nixpkgs.nixlore.dev>
In-Reply-To: <135437.patch.cd39a842fd58@nixpkgs.nixlore.dev>
References: <135437@nixpkgs.nixlore.dev> <135437.patch.cd39a842fd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135437#discussion_r694837027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
> @@ -1,36 +1,42 @@
> [...]
> -    ++ (lib.optionals (!stdenv.isDarwin) [ wxGTK30 ])
> -    ++ (lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon Cocoa IOKit wxmac ]));
> +  buildInputs = [ capstone jansson lua5_3 ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ wxGTK31 ]
> +    ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa IOKit wxmac ];
>  
> -  makeFlags = [ "prefix=$(out)" ] ++ (lib.optionals stdenv.isDarwin [ "-f Makefile.osx" ]);
> +  makeFlags = [ "prefix=$(out)" ] ++ lib.optionals stdenv.isDarwin [ "-f Makefile.osx" ];

```suggestion
  makeFlags = [ "prefix=$(out)" ]
    ++ lib.optionals stdenv.isDarwin [ "-f Makefile.osx" ];
```
