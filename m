From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Thu, 23 Mar 2023 14:59:35 +0000
Message-ID: <222701.rc1146333631@nixpkgs.nixlore.dev>
In-Reply-To: <222701.patch.a74f2234b4ac@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev> <222701.patch.a74f2234b4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#discussion_r1146333631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -389,7 +390,7 @@ buildStdenv.mkDerivation ({
>      (enableFeature enableDebugSymbols "debug-symbols")
>    ]
>    ++ lib.optionals enableDebugSymbols [ "--disable-strip" "--disable-install-strip" ]
> -  ++ lib.optional enableOfficialBranding "--enable-official-branding"
> +  ++ lib.optionals enableOfficialBranding [ "--enable-official-branding" "--with-branding=browser/branding/${branding}" ]

Ideally we could stick with the default branding value for most consumers of `buildMozillaMach`.

Please note that this function serves firefox, firefox-esr, librewolf, thunderbird, soon apparently also betterbird, and at least the mail clients are left out of consideration here. 

If we make the branding overridable, then the whole path (`browser/branding/official`) needs to be configurable, not just its final segment.

For most causes not setting the branding does work, so I would only want it to be set in cases where it does not work out.
