From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Thu, 18 Aug 2022 12:24:07 +0000
Message-ID: <187252.rc949063892@nixpkgs.nixlore.dev>
In-Reply-To: <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r949063892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -114,10 +114,6 @@ let
>          ++ optional (lib.versionAtLeast version "5.2" && lib.versionOlder version "5.4") ./gen-kheaders-metadata.patch;
>  
>        prePatch = ''

This should be done in postPatch because it can break upstream patches.
