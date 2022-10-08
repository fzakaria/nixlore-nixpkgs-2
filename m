From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No GSettings schemas are installed on the system (pkgs.onlykey)
Date: Sat, 08 Oct 2022 15:19:34 +0000
Message-ID: <181500.c1272341222@nixpkgs.nixlore.dev>
In-Reply-To: <181500@nixpkgs.nixlore.dev>
References: <181500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181500#issuecomment-1272341222
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the important parts of default.nix are

```nix
{
  script = writeShellScript "${onlykey.packageName}-starter-${onlykey.version}" ''
    ${node_webkit}/bin/nw ${onlykey}/lib/node_modules/${onlykey.packageName}/build
  '';
}
```

and


```nix
runCommand "${onlykey.packageName}-${onlykey.version}" { } ''
  mkdir -p $out/bin
  ln -s ${script} $out/bin/onlykey
''
```

runCommand
https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-runCommand

so you could replace the `runCommand` call with the usual

```nix
stdenv.mkDerivation {
  pname = "...";
  version = "...";
  nativeBuildInputs = [ wrapGAppsHook ];
  dontUnpack = true;
  buildPhase = ''
    mkdir -p $out/bin
    ln -s ${script} $out/bin/onlykey
  '';
}
```
