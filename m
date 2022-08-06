From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: fix g-i and double wrapping
Date: Sat, 06 Aug 2022 12:36:29 +0000
Message-ID: <185310.rc939524037@nixpkgs.nixlore.dev>
In-Reply-To: <185310.rc939482944@nixpkgs.nixlore.dev>
References: <185310@nixpkgs.nixlore.dev> <185310.rc939482944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185310#discussion_r939524037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -47,6 +54,17 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  # no tests
> +  doCheck = false;

yes but we document it explicitly otherwise it is unclear in review
