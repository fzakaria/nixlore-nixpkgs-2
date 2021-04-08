From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxitreader: init at 2.4.4.0911
Date: Thu, 08 Apr 2021 00:11:06 +0000
Message-ID: <118769.rc609152456@nixpkgs.nixlore.dev>
In-Reply-To: <118769.patch.73d596e3f7cd@nixpkgs.nixlore.dev>
References: <118769@nixpkgs.nixlore.dev> <118769.patch.73d596e3f7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118769#discussion_r609152456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foxitreader/default.nix b/pkgs/applications/misc/foxitreader/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    input_file=$src/*.run
> +    mkdir -p extracted
> +    grep --only-matching --byte-offset --binary \
> +      --text -P '7z\xBC\xAF\x27\x1C\x00\x03' $input_file | cut -d: -f1 |

This needs a comment.
