From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 23:23:49 +0000
Message-ID: <164646.rc835978051@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc835973269@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc835973269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835978051
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -199,6 +205,7 @@ buildStdenv.mkDerivation ({
>      which
>      wrapGAppsHook
>    ]
> +  ++ lib.optionals pgoSupport [ xvfb-run ]

I really prefer optionals as it makes it easier to add further items to the list when necessary.
