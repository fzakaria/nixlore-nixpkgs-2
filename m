From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Thu, 20 Jan 2022 00:26:59 +0000
Message-ID: <144200.c1016994169@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-1016994169
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick example of patching this with an overlay:
```nix
let
  fetch-patch = builtins.toFile "fetch.patch" ''
    diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
    index f3662a54361..193656ccd41 100755
    --- a/pkgs/build-support/node/fetch-yarn-deps/index.js
    +++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
    @@ -36,6 +36,22 @@ const urlToName = url => {
     const downloadFileHttps = (fileName, url, expectedHash) => {
     	return new Promise((resolve, reject) => {
     		https.get(url, (res) => {
    +			if (res.statusCode === 301 || res.statusCode === 302) {
    +				return https.get(res.headers.location, (res) => {
    +					const file = fs.createWriteStream(fileName)
    +					const hash = crypto.createHash('sha1')
    +					res.pipe(file)
    +					res.pipe(hash).setEncoding('hex')
    +					res.on('end', () => {
    +						file.close()
    +						const h = hash.read()
    +						if (h != expectedHash) return reject(new Error(`hash mismatch, expected ''${expectedHash}, got ''${h}`))
    +							resolve()
    +						})
    +						res.on('error', e => reject(e))
    +					})
    +			}
    +
     			const file = fs.createWriteStream(fileName)
     			const hash = crypto.createHash('sha1')
     			res.pipe(file)
  '';
  overlay = _final: prev: {
    prefetch-yarn-deps = prev.prefetch-yarn-deps.overrideAttrs (_def: {
      postBuild = ''
        chmod +w libexec/index.js
        cp ${pkgs.path + /pkgs/build-support/node/fetch-yarn-deps/index.js} `
        `libexec/index.js
        patch -p5 libexec/index.js ${fetch-patch}
        patchShebangs libexec/index.js
      '';
    });
  };
  pin = builtins.fetchTarball {
    name = "nixpkgs";
    url = "https://github.com/NixOS/nixpkgs/archive/d5dae6569ea9952f1ae4e727946d93a71c507821.tar.gz";
    sha256 = "1w4wch077d2wgrdaya8y1pa34rzvh26xns6zgzr4kmlfd5g2rhwd";
  };
  pkgs = import pin { overlays = [ overlay ]; };
in
pkgs.fetchYarnDeps {
  yarnLock = pkgs.runCommandLocal "fix-yarn.lock" { } ''
    sed 's/\.tgz\?[^#]\+/\.tgz/g' ${./yarn.lock} > $out
  '';
  sha256 = pkgs.lib.fakeSha256;
}
```

Make sure to keep tab symbols in `fetch-patch` to reproduce.
