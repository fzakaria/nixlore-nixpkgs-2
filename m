From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: adopt package
Date: Thu, 04 Mar 2021 18:33:22 +0000
Message-ID: <114401.rc587717123@nixpkgs.nixlore.dev>
In-Reply-To: <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
References: <114401@nixpkgs.nixlore.dev> <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114401#discussion_r587717123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
> @@ -13,24 +28,49 @@ mkDerivation rec {
> [...]
>  
>    patches = [
> +    # Fix build with Qt 5.15 (missing QPainterPath include)
>      (fetchpatch {
>        url = "https://github.com/openstreetmap/merkaartor/commit/e72553a7ea2c7ba0634cc3afcd27a9f7cfef089c.patch";
>        sha256 = "NAisplnS3xHSlRpX+fH15NpbaD+uM57OCsTYGKlIR7U=";
>      })
> +  ] ++ lib.optionals withGpsdlib [

Can we apply this unconditionally to prevent bit rotting?
