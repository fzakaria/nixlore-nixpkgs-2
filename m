From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodes: init at 1.3.0
Date: Fri, 02 Jun 2023 18:05:23 +0000
Message-ID: <227980.rc1214667595@nixpkgs.nixlore.dev>
In-Reply-To: <227980.patch.be2631923659@nixpkgs.nixlore.dev>
References: <227980@nixpkgs.nixlore.dev> <227980.patch.be2631923659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227980#discussion_r1214667595
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/XcodesOrg/xcodes/releases/download/${version}/xcodes.zip";
> +    sha256 = "0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83any5";
> +  };
> +
> +  buildInputs = [ unzip ];
> +  phases = ["unpackPhase" "installPhase"];

Using `phases` is going to be deprecated (https://github.com/NixOS/nixpkgs/issues/28910), you should use `dontUnpack` and `dontInstall` instead.
