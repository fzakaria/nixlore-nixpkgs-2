From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 05 May 2023 05:49:34 +0000
Message-ID: <225513.rc1185719564@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1178058668@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1178058668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1185719564
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +}:
> +
> +{ extraLibs ? []
> +, precompile ? true
> +, setDefaultDepot ? true
> +, makeWrapperArgs ? ""
> +, packageOverrides ? {}
> +}@args:

Okay, upon reflection I think it's true people won't often want to change the arguments, so it's cleaner to go back to the override-based API. Did this in 66d562450a0c8bf0a6e92d7404831937ee0596c3
