From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 16:35:58 +0000
Message-ID: <144037.rc743815055@nixpkgs.nixlore.dev>
In-Reply-To: <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743815055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/marble-marcher/default.nix b/pkgs/games/marble-marcher/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +  installPhase = ''
> +    mkdir -p -- "$out"/bin || exit
> +    cp -- build/MarbleMarcher "$out"/bin || exit
> +    wrapProgram "$out/bin/MarbleMarcher" \
> +      --run ${lib.escapeShellArg "cd -- ${lib.escapeShellArg assets}"} || exit
> +  '';
> +  meta = with lib; {

```suggestion
  inherit pname version src;

  nativeBuildInputs = [ cmake makeWrapper ];

  buildInputs = [ eigen sfml libglvnd ];

  buildPhase = ''
    mkdir build
    (cd build && cmake "$src")
    cmake --build build
  '';

  installPhase = ''
    mkdir -p -- "$out"/bin || exit
    cp -- build/MarbleMarcher "$out"/bin || exit
    wrapProgram "$out/bin/MarbleMarcher" \
      --run ${lib.escapeShellArg "cd -- ${lib.escapeShellArg assets}"} || exit
  '';

  meta = with lib; {
```
We don't put whitespace in meta but between the other sections.
