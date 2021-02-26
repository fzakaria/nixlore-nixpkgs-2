From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 08:11:14 +0000
Message-ID: <112477.rc583454345@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582792886@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582792886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r583454345
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,8 +1,16 @@
> [...]
> -stdenvNoCC.mkDerivation ({
> +{ name
> +, version
> +, sha256
> +, src
> +, mixEnv ? "prod"
> +, debug ? false
> +, buildEnvVars ? { }

My understanding is that I am allowing everything to be overridable
https://github.com/NixOS/nixpkgs/pull/112477/files#diff-c0b648507e9e9261c37bbd0386d43e0daa993def72bd032b67b17b24e5e35e8cR20

The only reason i have added buildEnvVars is that they have a little bit of a special role in that they are needed for the fetching of dependencies as well.

Let me know if I misunderstood you.
