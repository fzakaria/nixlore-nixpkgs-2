From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxyrest: init at master
Date: Tue, 22 Sep 2020 14:30:57 +0000
Message-ID: <98449.rc492782493@nixpkgs.nixlore.dev>
In-Reply-To: <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
References: <98449@nixpkgs.nixlore.dev> <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98449#discussion_r492782493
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

Upstream says:

> This is a repository bundle (Doxyrest + AXL). With this bundle you can conveniently build Doxyrest and all the libraries it depends on -- in correct order and from the single source tree. 

Sounds like they try to solve a problem Nix already does.
