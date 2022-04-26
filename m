From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [py]qtwebengine: meta.platforms; use in qutebrowser, calibre
Date: Tue, 26 Apr 2022 11:05:07 +0000
Message-ID: <170196.rc858581449@nixpkgs.nixlore.dev>
In-Reply-To: <170196.patch.d53c8e99ee73@nixpkgs.nixlore.dev>
References: <170196@nixpkgs.nixlore.dev> <170196.patch.d53c8e99ee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170196#discussion_r858581449
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -132,5 +132,6 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>      description = "Keyboard-focused browser with a minimal GUI";
>      license     = licenses.gpl3Plus;
>      maintainers = with maintainers; [ jagajaga rnhmjoj ebzzry dotlambda ];
> +    platforms   = backendPackage.meta.platforms;

Just for stylistic considerations, I prefer `inherit (XXXXX.meta) platforms;`.
