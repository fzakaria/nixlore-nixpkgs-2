From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Sat, 16 Jul 2022 13:55:46 +0000
Message-ID: <178258.rc922682992@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r922682992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-NgFNiIg5XC3bkujN3lxET4btZRC5MltHQZdn/TSKLno=";
> +  };
> +
> +  preConfigure = ''
> +      mkdir -p ${placeholder "out"}/share/cpm
> +      cp ${cpm}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.35.1.cmake

This is a bit confusing to me.

`CPM.cmake` is a file to be employed during the building, or after it?

Because if it should be present only during the build of `poac`, then it should not be put on `$out`.
On the other hand, if it should be present after it, inside the installed package, then this is not a `postConfigure` phase but a `postInstall` one.
