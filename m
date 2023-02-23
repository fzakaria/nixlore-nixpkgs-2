From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: support https://github.com dependencies
Date: Thu, 23 Feb 2023 15:22:03 +0000
Message-ID: <212942.rc1115847593@nixpkgs.nixlore.dev>
In-Reply-To: <212942.patch.50eac4fc5c8a@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev> <212942.patch.50eac4fc5c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942#discussion_r1115847593
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
> @@ -20,9 +21,15 @@ function urlToName(url) {
> [...]
> -  return url
> +  let name = url
>      .replace(/https:\/\/(.)*(.com)\//g, "") // prevents having long directory names
>      .replace(/[@/%:-]/g, "_"); // replace @ and : and - and % characters with underscore
> +
> +  if (!(name.endsWith(".tar.gz") || name.endsWith(".tgz"))) {
> +    name = name + ".tgz";
> +  }

Apologies for taking so long to properly review this

What was the motivation for this change?

It's backwards in-compatible with the `fetchYarnDeps` FOD fetcher iirc
