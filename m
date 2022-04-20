From: "sledgehammervampire" <sledgehammervampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: make closer to upstream
Date: Wed, 20 Apr 2022 06:07:26 +0000
Message-ID: <157629.rc853756797@nixpkgs.nixlore.dev>
In-Reply-To: <157629.rc839527520@nixpkgs.nixlore.dev>
References: <157629@nixpkgs.nixlore.dev> <157629.rc839527520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157629#discussion_r853756797
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -1,6 +1,38 @@
> [...]
> +      cp libsha1.so $out/lib/libsha1.so
> +    '';
> +  };
> +  ml_home = runCommand "ml-home" { } ''
> +    mkdir $out
> +    ln -s ${polyml}/bin/* $out
> +    ln -s ${polyml}/lib/* $out
> +    ln -s ${sha1}/lib/* $out

Oh, I don't think that will work, since I'm pretty sure Isabelle wants libsha1.so in the same directory as the poly binary.
