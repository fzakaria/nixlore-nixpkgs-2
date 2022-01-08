From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 22:22:23 +0000
Message-ID: <154026.rc780712802@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708730@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780712802
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preBuild = ''
> +    # Leak some memory, reverting this commit. Otherwise there's a segfault
> +    # that's being debugged in https://github.com/coin-or/CyLP/issues/105
> +    substituteInPlace cylp/cy/CyClpSimplex.pyx --replace \
> +      'del self.CppSelf' \
> +      'pass'
> +
> +    # Rebuild all cython files

I wrote a bit more in the comment about why this is a good idea. They ship codegen'd  C++ files on github, but for us its better to regenerate them.
