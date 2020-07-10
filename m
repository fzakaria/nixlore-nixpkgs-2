From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-c: Init at 0.2
Date: Fri, 10 Jul 2020 11:57:03 +0000
Message-ID: <92815.rc452797948@nixpkgs.nixlore.dev>
In-Reply-To: <92815.patch.30a2f403367b@nixpkgs.nixlore.dev>
References: <92815@nixpkgs.nixlore.dev> <92815.patch.30a2f403367b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92815#discussion_r452797948
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/redo-c/default.nix b/pkgs/development/tools/build-managers/redo-c/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leahneukirchen";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "11wc2sgw1ssdm83cjdc6ndnp1bv5mzhbw7njw47mk7ri1ic1x51b";
> +  };
> +
> +  postPatch = ''

How about integrating build and installation like this:
```suggestion
  buildPhase = ''
    gcc -o redo redo.c
    sh links.do
  '';
  
  installPhase = ''
    	mkdir -p "$(out)/bin"
￼	    cp --no-dereference redo redo-* "$(out)/bin"
  '';
```
This is more compact and we do not need to add a separate file.
