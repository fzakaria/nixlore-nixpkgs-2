From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix builds with crash reporting disabled
Date: Mon, 16 May 2022 20:45:44 +0000
Message-ID: <173235.rc874142378@nixpkgs.nixlore.dev>
In-Reply-To: <173235.patch.4a1f7f84724e@nixpkgs.nixlore.dev>
References: <173235@nixpkgs.nixlore.dev> <173235.patch.4a1f7f84724e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173235#discussion_r874142378
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -217,6 +214,7 @@ buildStdenv.mkDerivation ({
>      wrapGAppsHook
>    ]
>    ++ lib.optionals pgoSupport [ xvfb-run ]
> +  ++ lib.optionals crashreporterSupport [ dump_syms ]

```suggestion
  ++ lib.optionals crashreporterSupport [ dump_syms ]
  ++ lib.optionals pgoSupport [ xvfb-run ]
```

Alphabetical ordering
