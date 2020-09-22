From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxyrest: init at master
Date: Tue, 22 Sep 2020 15:17:16 +0000
Message-ID: <98449.rc492821462@nixpkgs.nixlore.dev>
In-Reply-To: <98449.rc492782493@nixpkgs.nixlore.dev>
References: <98449@nixpkgs.nixlore.dev> <98449.rc492782493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98449#discussion_r492821462
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxyrest/default.nix b/pkgs/development/tools/documentation/doxyrest/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ expat lua5 ragelDev which cmake ];
> +
> +  # otherwise "cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]"
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A compiler from Doxygen XML to reStructuredText";

I'm not against the usage of `fetchSubmodules`. I just think that the submodules should be exposed as Nix derivations, because yes, someone may find use to them in the future, and if they produce shared libraries they should be shared in the Nix Store.

> by checking which commits the submodules are pinned to) every time

You could write an `updateScript`, that will fetch the matching commits of these submodules, given a `rev` of the main repo, and then write a json / Nix file that will be used by the expression of https://github.com/vovkos/doxyrest .
