From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: Add option to install the linter
Date: Wed, 23 Mar 2022 13:27:17 +0000
Message-ID: <159997.rc833265580@nixpkgs.nixlore.dev>
In-Reply-To: <159997.rc832809272@nixpkgs.nixlore.dev>
References: <159997@nixpkgs.nixlore.dev> <159997.rc832809272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159997#discussion_r833265580
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "0v6scc2rhj6bjv530gzz6i57czzcgpkw7a9iqnfdnm5gvs5qjk7a";
> +  };
> +
> +  installPhase = import ./mkBuild.nix { isabelle = isabelle; path = "${pname}-${version}"; };
> +
> +  postPatch = ''
> +    patchShebangs .

This was leftover from trying to get this working at all. I removed it completely now
