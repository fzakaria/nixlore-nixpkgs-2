From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Fri, 05 Nov 2021 14:54:15 +0000
Message-ID: <141413.rc743732197@nixpkgs.nixlore.dev>
In-Reply-To: <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev> <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#discussion_r743732197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -1,54 +1,26 @@
> [...]
> -  ];
> -
> -  dontBuild = true;
> -  dontConfigure = true;
> -  dontWrapQtApps = true;
> +  src = srcs.${stdenv.hostPlatform.system} or throwSystem;
>  
>    meta = with lib; {

meta should always be last.
