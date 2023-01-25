From: "mdr" <mdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detekt: init at 1.22.0
Date: Wed, 25 Jan 2023 11:06:32 +0000
Message-ID: <211352.rc1086499734@nixpkgs.nixlore.dev>
In-Reply-To: <211352.rc1086447701@nixpkgs.nixlore.dev>
References: <211352@nixpkgs.nixlore.dev> <211352.rc1086447701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211352#discussion_r1086499734
X-GitHub-Login: mdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    makeWrapper ${jre_headless}/bin/java $out/bin/${pname} --add-flags "-jar $src"

👍 Thanks for digging out the example, I'll make the change. 

For my own learning about Nix (I'm very much a newbie at the technology) - what's the difference between referencing `$src` and copying the jar to `$out`?
