From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Sat, 15 Apr 2023 12:26:18 +0000
Message-ID: <193679.rc1167487727@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153358030@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1167487727
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ nim ]
> +    ++ lib.optionals stdenv.isDarwin [ cmake ];
> +
> +  buildInputs = let
> +    # Fix for Nim compiler calling 'git rev-parse' and 'lsb_release'.
> +    fakeGit = writeScriptBin "git" "echo $commit";

I'm going to be maintaining this and I'll somehow cope with the immense burden of updating the `commit` attribute.
