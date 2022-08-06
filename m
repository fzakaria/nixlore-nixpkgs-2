From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: fix g-i and double wrapping
Date: Sat, 06 Aug 2022 04:48:11 +0000
Message-ID: <185310.rc939482944@nixpkgs.nixlore.dev>
In-Reply-To: <185310.patch.c0bf3e53b16f@nixpkgs.nixlore.dev>
References: <185310@nixpkgs.nixlore.dev> <185310.patch.c0bf3e53b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185310#discussion_r939482944
X-GitHub-Login: oxalica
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

Doesn't it simply do nothing if there are no tests?
