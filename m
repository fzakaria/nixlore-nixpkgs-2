From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searxng: unstable-2023-06-26 -> unstable-2023-07-19, freeze version
Date: Thu, 20 Jul 2023 11:38:37 +0000
Message-ID: <244473.rc1269338826@nixpkgs.nixlore.dev>
In-Reply-To: <244473.rc1269314784@nixpkgs.nixlore.dev>
References: <244473@nixpkgs.nixlore.dev> <244473.rc1269314784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244473#discussion_r1269338826
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searxng/default.nix b/pkgs/servers/web-apps/searxng/default.nix
> @@ -3,24 +3,40 @@
> [...]
> +      commitAbbrev = builtins.substring 0 8 commit;
> +    in
> +    ''
> +      export SEARX_DEBUG="true";
> +
> +      cat > searx/version_frozen.py <<EOF
> +      VERSION_STRING="${versionString}+${commitAbbrev}"
> +      VERSION_TAG="${versionString}+${commitAbbrev}"

`versionString` is calculated from the package version in line 26, so `versionString = lib.concatStringsSep "." (builtins.tail (lib.splitString "-" version))`. Currently, this results in `2023.07.19`.

I don't think PEP-440 impacts the nix package at all as versioning is entirely handled through nix (which only cares about the package version). The `VERSION_STRING` written to `version_frozen.py` is only used for displaying in the web interface as far as I can tell.
