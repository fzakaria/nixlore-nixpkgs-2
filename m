From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package pkgbuild crashes with *** buffer overflow detected ***
Date: Fri, 23 Jul 2021 11:21:28 +0000
Message-ID: <123209.c885572072@nixpkgs.nixlore.dev>
In-Reply-To: <123209@nixpkgs.nixlore.dev>
References: <123209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123209#issuecomment-885572072
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a related problem, I was pulling in a very large number of packages into my development environment. After a bit of debugging, I figured out the `$R_LIBS_SITE` was getting truncated.

The typical R installation has a handful of library paths, (something like system, admin provided global, and user installed local), and R looks in each folder for subfolders to find packages. NixOS is an unusual host system for an R installation, because NixOS gives every package an entry in `$R_LIBS_SITE`. You go from ~4 to 5 entries in `$R_LIBS_SITE` to an entry per package.

I put together a wrapper for R that symlinks all the packages into a "system library", so `$R_LIBS_SITE` can contain a single entry. I am managing ~400 packages this way.
```nix
{
  pkgs,
  R,
  makeWrapper,
  rPa,
  stdenv,
  util-linux
}:

#takes a list of rPackages, and copies each into it's own out
let

  in stdenv.mkDerivation{

    name = R.name + "-wrapper-compact-lib";

    buildInputs = [makeWrapper R] ++ rPa;

    unpackPhase = ":";

    installPhase = ''
               mkdir -p $out/library
while IFS=':' read -r -a RP; do
  for rpp in ''${RP[@]}; do
    for dir in $rpp/*/; do
      ln -sr $dir $out/library/
    done
  done
done <<< $R_LIBS_SITE
mkdir -p $out/bin
cd ${R}/bin
for exe in *;do
makeWrapper ${R}/bin/$exe $out/bin/$exe \
  --set "R_LIBS_SITE" "$out/library"
done
'';

}
```
I named the file `nix_r_compact_libs.nix`, then included the following line to include the R wrapper in the environment packages:
```nix
(pkgs.callPackage ./nix_r_compact_libs.nix {rPa = rpackages;})
```
where `rpackages` is just a list of R packages.

Code currently lives in my github repo because there is a backlog of PR's for the R language in nixpkgs at the moment.
https://github.com/PhDyellow/nix_r_dev_shell
