From: "return42" <return42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searxng: unstable-2023-06-26 -> unstable-2023-07-19, freeze version
Date: Thu, 20 Jul 2023 11:17:42 +0000
Message-ID: <244473.rc1269314784@nixpkgs.nixlore.dev>
In-Reply-To: <244473.patch.c6b3caa1fdd8@nixpkgs.nixlore.dev>
References: <244473@nixpkgs.nixlore.dev> <244473.patch.c6b3caa1fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244473#discussion_r1269314784
X-GitHub-Login: return42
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

Is `${versionString}` replaced by the nixos package version (`unstable-2023-07-19` from above)?

If so you might run into trouble with [PEP-440 Version scheme](https://peps.python.org/pep-0440/#version-scheme) .. in the past we (SearXNG team) we had some trouble with the version scheme accepted by pip and other versioning tools (that implement strict PEP-440' versions scheme).

- https://github.com/searxng/searxng/pull/2122
- https://github.com/searxng/searxng/pull/2117
