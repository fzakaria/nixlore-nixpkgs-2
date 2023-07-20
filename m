From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searxng: unstable-2023-06-26 -> unstable-2023-07-19, freeze version
Date: Thu, 20 Jul 2023 12:27:09 +0000
Message-ID: <244473.rc1269388777@nixpkgs.nixlore.dev>
In-Reply-To: <244473.rc1269314784@nixpkgs.nixlore.dev>
References: <244473@nixpkgs.nixlore.dev> <244473.rc1269314784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244473#discussion_r1269388777
X-GitHub-Login: SuperSandro2000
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

That should be fine, as long as pip isn't complaining. If we need more information than currently available we should just fill them with dummy values to keep things simple.
