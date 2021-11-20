From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keen4: convert away from builder.sh
Date: Sat, 20 Nov 2021 02:27:31 +0000
Message-ID: <146713.rc753621829@nixpkgs.nixlore.dev>
In-Reply-To: <146713.patch.046ac66948a7@nixpkgs.nixlore.dev>
References: <146713@nixpkgs.nixlore.dev> <146713.patch.046ac66948a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146713#discussion_r753621829
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/default.nix b/pkgs/games/keen4/default.nix
> @@ -2,16 +2,45 @@
> [...]
>      sha256 = "12rnc9ksl7v6l8wsxvr26ylkafzq80dbsa7yafzw9pqc8pafkhx1";
>    };
>  
>    nativeBuildInputs = [ unzip ];
>  
> -  inherit dosbox;
> +  installPhase = ''
> +    mkdir -p $out/share/keen4

Variable substitutions should be quoted to allow for whitespace in filenames. Ditto in the rest of the script.
