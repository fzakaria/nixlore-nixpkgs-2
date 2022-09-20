From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-esr-91-unwrapped: drop
Date: Tue, 20 Sep 2022 14:02:48 +0000
Message-ID: <191727.rc975408351@nixpkgs.nixlore.dev>
In-Reply-To: <191727.patch.766a59d21521@nixpkgs.nixlore.dev>
References: <191727@nixpkgs.nixlore.dev> <191727.patch.766a59d21521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191727#discussion_r975408351
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -228,7 +228,6 @@ buildStdenv.mkDerivation ({
>      })
>    ]
>    ++ lib.optional (lib.versionAtLeast version "86") ./env_var_for_system_dir-ff86.patch
> -  ++ lib.optional (lib.versionAtLeast version "90" && lib.versionOlder version "95") ./no-buildconfig-ffx90.patch
>    ++ lib.optional (lib.versionAtLeast version "96") ./no-buildconfig-ffx96.patch

some of these can be made unconditional now, but we can do that in a separate PR
