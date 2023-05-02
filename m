From: "htkarabulut" <htkarabulut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: minbrowser
Date: Tue, 02 May 2023 10:02:58 +0000
Message-ID: <229341.c1531206013@nixpkgs.nixlore.dev>
In-Reply-To: <229341@nixpkgs.nixlore.dev>
References: <229341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229341#issuecomment-1531206013
X-GitHub-Login: htkarabulut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not experienced in Nix language but I tried to package myself which I failed with error:

```
unpacking sources
unpacking source archive /nix/store/rgcmd77j53b1zy942g6igp2dswpwnc4s-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
npm ERR! code EAI_AGAINdealTree buildDeps[0m
npm ERR! syscall getaddrinfo
npm ERR! errno EAI_AGAIN
npm ERR! request to https://registry.npmjs.org/archiver failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org

npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

error: builder for '/nix/store/2m5kw4603wpcxffyw3jacdph3msa56j0-min-1.27.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/qg1j2ijm7ww0cm92qysq11as03m0dha5-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a4pn72j4gq4nq74vj4gk3mg9wdxfw6zq-min-1.27.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sk2h7xgsqsk4xh9j9i271bii9z0j5svl-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8vdldhcajncsmi72mqxb601sq8njlmf-nixos-system-computhemaker-22.11.3940.15b75800dce.drv' failed to build
```

The Nix file I used with help of ChatGPT:
```nix
{ stdenv, lib, appimageTools, fetchFromGitHub, fetchurl, makeDesktopItem, nodejs, python2, p7zip }:

let
  pname = "min";
  version = "1.27.0";
  src = fetchFromGitHub {
    owner = "minbrowser";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-mxDU/yNJUVuNw/Ts1nUFYCM0cY2KNCmuPIAD16AmTbo=";
  };
in
stdenv.mkDerivation {
  name = "${pname}-${version}";
  inherit src;

  nativeBuildInputs = [ nodejs python2 ];

  buildPhase = ''
    runHook preBuild
    npm i
    npm run buildAppImage
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp -r out/app/Min-linux-x64 $out/bin
    ln -s $out/bin/Min-linux-x64/Min $out/bin/min
    runHook postInstall
  '';

  desktopItems = [ (makeDesktopItem {
    name = pname;
    exec = "min";
    icon = "min";
    desktopName = "Min";
    genericName = "Min Browser";
    # categories = "Network;WebBrowser;";
    categories = [ "Network" "WebBrowser" ];
    # mimeTypes = "x-scheme-handler/http;x-scheme-handler/https;text/html;text/xml;application/xhtml+xml;";
    mimeTypes = [ "x-scheme-handler/http" "x-scheme-handler/https" "text/html" "text/xml" "application/xhtml+xml" ];
  }) ];

  meta = with lib; {
    description = "A smarter browser with information from the web";
    homepage = "https://minbrowser.github.io/min/";
    license = licenses.asl20;
    maintainers = [ ];
    platforms = platforms.linux;
  };
}
```
