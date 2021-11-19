From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 16:09:32 +0000
Message-ID: <146430.rc753330033@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc753316225@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc753316225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753330033
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, glean-sdk
> +, python-hglib
> +, sentry-sdk
> +, setuptools
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "MozPhab";

That's a little unfortunate. Is this a convention in NixOS packaging, or somewhere more general? Clearly, it's not a technical limitation, since the current PR works without warnings or errors.
Unfortunate, because the binary is `moz-phab`, and it would make sense to enable it via `moz-phab` package (as opposed to MozPhab).
