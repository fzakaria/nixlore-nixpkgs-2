From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Mon, 10 Jul 2023 03:38:04 +0000
Message-ID: <242545.rc1257682329@nixpkgs.nixlore.dev>
In-Reply-To: <242545.rc1257570403@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.rc1257570403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257682329
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
> @@ -35,11 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://invisible-island.net/dialog/dialog.html";
>      description = "Display dialog boxes from shell";
> -    license = licenses.lgpl21Plus;
> -    maintainers = with maintainers; [ AndersonTorres spacefrogg ];
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ AndersonTorres spacefrogg ];

I  decline, because of the harms of nested `with`s.
