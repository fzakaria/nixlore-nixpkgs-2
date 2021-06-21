From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:36:19 +0000
Message-ID: <127724.rc655748011@nixpkgs.nixlore.dev>
In-Reply-To: <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655748011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wikidpad/default.nix b/pkgs/applications/misc/wikidpad/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  propagatedBuildInputs = [ sqlite ]; # NOTE: wikidpad uses its own ctypes wrapper for sqlite, using cdll.
> +                                      # This is also why we add it to LD_LIBRARY_PATH.
> +  installPhase = ''
> +    mkdir -p -- "$out"/bin
> +    cp -r -- ${src}/. "$out"
> +    cp -- ${launcher} "$out"/bin/${mainProgram}
> +    '';

```suggestion
  installPhase = ''
    mkdir -p $out/bin
    cp -r ${src}/. $out
    cp ${launcher} $out/bin/WikidPad
  '';
```
