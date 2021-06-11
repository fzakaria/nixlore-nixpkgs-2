From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-rebuild now copies entire build closure when targeting remote hosts
Date: Fri, 11 Jun 2021 16:26:25 +0000
Message-ID: <126525.c859698801@nixpkgs.nixlore.dev>
In-Reply-To: <126525@nixpkgs.nixlore.dev>
References: <126525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126525#issuecomment-859698801
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure how #119540 introduced this behaviour. The only thing I added there was a function allowing flakes to be built remotely. Copying results to the target host was not touched in that PR.

Previous behavior created a realised outpath:
```
           outLink=$tmpDir/result
            nix "${flakeFlags[@]}" build "$flake#$flakeAttr.config.system.build.toplevel" \
              "${extraBuildFlags[@]}" "${lockFlags[@]}" --out-link $outLink
            pathToConfig="$(readlink -f $outLink)"
```

new behavior creates a derivation, then `nix copy`'s it:
```
       local drv="$(nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildArgs[@]}")"
        if [ -a "$drv" ]; then
            NIX_SSHOPTS=$SSHOPTS nix "${flakeFlags[@]}" copy --derivation --to "ssh://$buildHost" "$drv"
            buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
```

for a `.drv` to be valid, it needs every single .drv dependency. For me, this is 2000-5000 `.drv` and FOD paths which need to be instantiated and copied; as opposed to ~120 new outpaths
