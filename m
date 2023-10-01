From: "badly-drawn-wizards" <badly-drawn-wizards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: joern
Date: Sun, 01 Oct 2023 07:57:31 +0000
Message-ID: <240700.c1741995933@nixpkgs.nixlore.dev>
In-Reply-To: <240700@nixpkgs.nixlore.dev>
References: <240700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240700#issuecomment-1741995933
X-GitHub-Login: badly-drawn-wizards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ lib
, fetchzip
, stdenv
, jre }:

stdenv.mkDerivation (finalAttrs: {
  pname = "joern";
  version = "v2.0.102";

  src = fetchzip {
    url = "https://github.com/joernio/joern/releases/download/${finalAttrs.version}/joern-cli.zip";
    hash = "sha256-bYBCs0i/TjmTEXQDtqjaHhLMVX3QLLuy8EUFpi5JHMI=";
  };

  postPatch = ''
    # TODO: determine if this does anything
    echo -java-home ${jre.home} >>conf/sbtopts

    rm ./*.bat ./bin/*.bat
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/joern

    cp -ra . $out/share/joern
    ln -st $out $out/share/joern/bin

    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://joern.io/";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [
      binaryBytecode
    ];
    description = "A platform for analyzing source code, bytecode, and binary executables.";
    maintainers = [];
    platforms = platforms.unix;
  };
})
```

Here's a start. However it uses a fat release with all dependencies. Not sure what the nixpkgs policy is there.
