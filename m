From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt-live-server: add missing ctime include
Date: Sat, 27 May 2023 13:57:17 +0000
Message-ID: <234409.rc1207993455@nixpkgs.nixlore.dev>
In-Reply-To: <234409.patch.d07a2fc11806@nixpkgs.nixlore.dev>
References: <234409@nixpkgs.nixlore.dev> <234409.patch.d07a2fc11806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234409#discussion_r1207993455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/srt-live-server/default.nix b/pkgs/applications/video/srt-live-server/default.nix
> @@ -19,6 +20,12 @@ stdenv.mkDerivation rec {
> [...]
>      # https://github.com/Edward-Wu/srt-live-server/pull/94
>      ./fix-insecure-printfs.patch
> +
> +    # https://github.com/Edward-Wu/srt-live-server/pull/127  # adds `#include <ctime>`
> +    (fetchpatch {
> +       url = "https://github.com/Edward-Wu/srt-live-server/commit/a7460c334735f54f4ad05ab302e0c3484eeb376b.patch";
> +       sha256 = "sha256-UoNbyNf2IVXi97E9D4OIoPXmXUcS2e93nu7kDECYe0I=";
> +    })

Could you please just put the patch file in nixpkgs, so that we don't lose it when the fork is updated or deleted?
