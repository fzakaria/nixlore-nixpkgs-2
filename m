From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 23:09:14 +0000
Message-ID: <109393.rc563210777@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157379@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563210777
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +      src = ./bee-clef.patch;
> +      clef = "${go-ethereum}/bin/clef";
> +      inherit outputDir;
> +
> +      # this fails, but i also need to somehow inject paths that are referring to files in $out 
> +      #??? inherit out;
> +    })
> +  ];

Either way works, but I think achieving the same with a patch is probably more cumbersome and using `substituteInPlace` for fixing paths is pretty common practice.

What you prefer.
