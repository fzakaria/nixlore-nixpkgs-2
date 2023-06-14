From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runCommand: set meta.position from the arguments
Date: Wed, 14 Jun 2023 21:24:47 +0000
Message-ID: <237594.rc1230185493@nixpkgs.nixlore.dev>
In-Reply-To: <237594.rc1230165823@nixpkgs.nixlore.dev>
References: <237594@nixpkgs.nixlore.dev> <237594.rc1230165823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237594#discussion_r1230185493
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -87,6 +87,10 @@ rec {
>        inherit buildCommand name;
>        passAsFile = [ "buildCommand" ]
>          ++ (derivationArgs.passAsFile or []);
> +      pos =
> +        if derivationArgs ? nativeBuildInputs then builtins.unsafeGetAttrPos "nativeBuildInputs" derivationArgs
> +        else if derivationArgs ? buildInputs then builtins.unsafeGetAttrPos "buildInputs" derivationArgs
> +        else null;

Thought it might be overkill, but sure.
