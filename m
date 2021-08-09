From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.composer does not pick up php.withExtensions
Date: Mon, 09 Aug 2021 00:33:41 +0000
Message-ID: <132972.c894883606@nixpkgs.nixlore.dev>
In-Reply-To: <132972@nixpkgs.nixlore.dev>
References: <132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132972#issuecomment-894883606
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing this in configuration.nix on nixOS.
```
nixpkgs.config.packageOverrides = pkgs: {
  php = pkgs.php.buildEnv {
    extensions = { enabled, all }: enabled ++ [ all.xsl ];
    extraConfig = ''
      memory_limit = 64G
    '';
  };
};
environment.systemPackages = with pkgs; [
  composer
]

```
To get composer to use custom php I had to alter its default.nix in nixpkgs:
```
{ mkDerivation, fetchurl, makeWrapper, unzip, lib, php, pkgs }:
let
  pname = "composer";
  version = "2.1.5";
  php = pkgs.php.withExtensions ({ enabled, all }: enabled ++ [ all.xsl ]);   <---- HAD TO ADD THIS

in
mkDerivation {
  inherit pname version;

  src = fetchurl {
    url = "https://getcomposer.org/download/${version}/composer.phar";
    sha256 = "1v4hjwbv1y5jvj91i2fj8bvmfsymp9ls8h231zd85svfqdy5b5dy";
  };

  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    install -D $src $out/libexec/composer/composer.phar
    makeWrapper ${php}/bin/php $out/bin/composer \
      --add-flags "$out/libexec/composer/composer.phar" \
      --prefix PATH : ${lib.makeBinPath [ unzip ]}
    runHook postInstall
  '';

  meta = with lib; {
    description = "Dependency Manager for PHP";
    license = licenses.mit;
    homepage = "https://getcomposer.org/";
    maintainers = with maintainers; [ offline ] ++ teams.php.members;
  };
}

```
