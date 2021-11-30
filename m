From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keen4: convert away from builder.sh
Date: Tue, 30 Nov 2021 17:08:44 +0000
Message-ID: <146713.rc759490122@nixpkgs.nixlore.dev>
In-Reply-To: <146713.rc753621829@nixpkgs.nixlore.dev>
References: <146713@nixpkgs.nixlore.dev> <146713.rc753621829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146713#discussion_r759490122
X-GitHub-Login: SuperSandro2000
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

$out cannot contain any whitespace or everything will fall apart. There are probably many more changes required to make this work with whitespaces and should probably be an RFC.
