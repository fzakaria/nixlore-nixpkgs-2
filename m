From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxyrest: init at master
Date: Tue, 22 Sep 2020 15:06:07 +0000
Message-ID: <98449.rc492811302@nixpkgs.nixlore.dev>
In-Reply-To: <98449.rc492782493@nixpkgs.nixlore.dev>
References: <98449@nixpkgs.nixlore.dev> <98449.rc492782493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98449#discussion_r492811302
X-GitHub-Login: HaoZeke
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

I do not believe it makes sense to manually track the build repo (by checking which commits the submodules are pinned to) every time, just because "it feels more Nix like". There are reasons why we have support for `fetchSubmodules` and this is a good example IMO.
