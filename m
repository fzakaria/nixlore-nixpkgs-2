From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 11:57:54 +0000
Message-ID: <239349.rc1239730490@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239708515@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239708515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239730490
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  launch-silhouette_multi = writeScript "silhouette_multi.sh" ''
> +    cd $(dirname $0)
> +    ./silhouette_multi.py "$@"
> +  '';
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "inkscape-silhouette";
> +  version = "1.28.pre+unstable=2023-06-03"; # Note: there has been lot of as-yet-not-released development since 1.27 was released: https://github.com/fablabnbg/inkscape-silhouette/releases/tag/v1.27

Ooh, I'm not sure where I got this from, but I was following some other package in nixpkgs.

[According to @jtojnar](https://github.com/jfly/nixpkgs/blob/0ab50cfea23ff108aee2888125f5b9187af8a220/doc/languages-frameworks/python.section.md?plain=1#L726-L727), there *is* a recommendation, so I'll update this to follow that!
