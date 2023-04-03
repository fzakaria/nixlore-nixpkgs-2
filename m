From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 03 Apr 2023 07:23:32 +0000
Message-ID: <193679.rc1155572444@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153358030@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1155572444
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

But I don't want the version. I want the commit. Why would I change it like that?
