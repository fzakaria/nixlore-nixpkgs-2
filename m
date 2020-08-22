From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdt: init at 1.3.3
Date: Sat, 22 Aug 2020 23:39:27 +0000
Message-ID: <96038.rc475149430@nixpkgs.nixlore.dev>
In-Reply-To: <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
References: <96038@nixpkgs.nixlore.dev> <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96038#discussion_r475149430
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/hdt/default.nix b/pkgs/misc/hdt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rdfhdt";
> +    repo = "hdt-cpp";
> +    rev = "v${version}";
> +    sha256 = "1vsq80jnix6cy78ayag7v8ajyw7h8dqyad1q6xkf2hzz3skvr34z";
> +  };
> +
> +  phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";

Don't specify the phases. If you want to disable a single phase, do `dontBuild = true;` as an example.
