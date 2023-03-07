From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 02:10:11 +0000
Message-ID: <219166.rc1127267083@nixpkgs.nixlore.dev>
In-Reply-To: <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1127267083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -102,15 +102,32 @@
> [...]
> +, kxmlgui ? null
> +, phonon ? null
> +, qtdeclarative ? null
> +, qtquickcontrols ? null
> +, qtsvg ? null
> +, qttools ? null
> +, solid ? null
> +, sonnet ? null

If we are refactoring things we should get rid of all those ``? null``. Those packages are not null and overwriting packages with null is not good style.
