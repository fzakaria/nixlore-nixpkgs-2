From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 27 Apr 2023 09:44:50 +0000
Message-ID: <225513.rc1178900519@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1178058668@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1178058668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1178900519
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

I thought it might be more idiomatic to separate the "dependencies" from the "arguments" of this function, and pass the latter as actual arguments. I don't feel strongly about it though.
