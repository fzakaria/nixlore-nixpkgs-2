From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: Provide appstream metadata
Date: Fri, 27 Sep 2024 14:52:52 +0000
Message-ID: <209512.rc1778750442@nixpkgs.nixlore.dev>
In-Reply-To: <209512.rc1064067970@nixpkgs.nixlore.dev>
References: <209512@nixpkgs.nixlore.dev> <209512.rc1064067970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209512#discussion_r1778750442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -489,6 +491,15 @@ buildStdenv.mkDerivation ({
> [...]
> +    # Install appstream metadata
> +    mkdir -p $out/share/metainfo
> +    # TODO: make input and output path configurable
> +    substituteInPlace ../taskcluster/docker/firefox-flatpak/org.mozilla.firefox.appdata.xml.in \
> +      --replace ' date="$DATE"' ""
> +    VERSION="${version}" envsubst \
> +      < ../taskcluster/docker/firefox-flatpak/org.mozilla.firefox.appdata.xml.in \
> +      > $out/share/metainfo/org.mozilla.firefox.appdata.xml

reads fine to me
