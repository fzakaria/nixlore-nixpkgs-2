From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: apply pending PR29162 to unbreak gnat6
Date: Mon, 23 May 2022 13:21:35 +0000
Message-ID: <173893.rc879450375@nixpkgs.nixlore.dev>
In-Reply-To: <173893.patch.3c211fb5915a@nixpkgs.nixlore.dev>
References: <173893@nixpkgs.nixlore.dev> <173893.patch.3c211fb5915a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173893#discussion_r879450375
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -134,6 +134,13 @@ stdenv.mkDerivation ({
>          url = "https://patchwork.sourceware.org/project/glibc/patch/20220314175316.3239120-2-sam@gentoo.org/raw/";
>          sha256 = "sq0BoPqXHQ69Vq4zJobCspe4XRfnAiuac/wqzVQJESc=";
>        })
> +
> +      /* Patch pending upstream inclusion to fix string.h syntax for older gcc.
> +         Needed to unbreak gnat bootstrap against old gcc in nixpkgs. */

Can you link https://patchwork.sourceware.org/project/glibc/patch/20220520150609.346566-1-slyfox@gentoo.org/ here? Was a bit hard to find the context initially.
