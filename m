From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Tue, 18 Jan 2022 18:52:29 +0000
Message-ID: <152518.rc787056348@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781141680@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781141680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r787056348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +    glibcLocales
> +    wrapGAppsHook
> +
> +    cmake
> +
> +    makeWrapper
> +
> +    aqbanking

I know through experience that makeWrapper, wrapGAppsHook and cmake need to be in nativeBuildInputs for cross compile to work. Otherwise the can't be run on the machine that does the build because they are present for the target arch. It is a bit complicated to explain but please change those packages back and then we can merge in my opinion.
