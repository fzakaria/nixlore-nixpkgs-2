From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Fri, 31 Jul 2020 03:45:50 +0000
Message-ID: <94251.rc463390085@nixpkgs.nixlore.dev>
In-Reply-To: <94251.rc463368845@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev> <94251.rc463368845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#discussion_r463390085
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -636,34 +636,34 @@ stdenv.mkDerivation ({
> [...]
> +// optionalAttrs (args ? patches)                { inherit patches; }
> +// optionalAttrs (args ? patchPhase)             { inherit patchPhase; }
> +// optionalAttrs (args ? preConfigure)           { inherit preConfigure; }
> +// optionalAttrs (args ? postConfigure)          { inherit postConfigure; }
> +// optionalAttrs (args ? preBuild)               { inherit preBuild; }
> +// optionalAttrs (args ? postBuild)              { inherit postBuild; }
> +// optionalAttrs (args ? doBenchmark)            { inherit doBenchmark; }
> +// optionalAttrs (args ? checkPhase)             { inherit checkPhase; }

My understanding of the code would be the only difference (beyond the increased laziness) is that the new one will pass through explicitly empty strings where the former would eat them (as it couldn't distinguish a passed empty string from a default empty string).
