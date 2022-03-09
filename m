From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 09 Mar 2022 18:54:40 +0000
Message-ID: <163477.rc822979425@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc822965037@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc822965037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r822979425
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenvNoCC, lib, fetchzip, autoPatchelfHook, elfutils, zlib }:
> +
> +stdenvNoCC.mkDerivation rec {

Ive tried building from source and it's been a nightmare because its all designed to be built within their dev containers.
This derivation just patches the prebuilt release so stdenvNoCC.mkDerivation is good.


For a source build I'll almost certainly be using buildGoModule
