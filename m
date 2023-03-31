From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albatross: exec: java: not found
Date: Fri, 31 Mar 2023 03:21:23 +0000
Message-ID: <223923.c1491234872@nixpkgs.nixlore.dev>
In-Reply-To: <223923@nixpkgs.nixlore.dev>
References: <223923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223923#issuecomment-1491234872
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work with java in PATH because their `albatross.sh` wrapper script assumes that it's called `albatross` when building the jar name.

The obvious solutions would be to either build our own wrapper in `combine.nix` or add an entry to `bin.nix`, with the latter probably being preferable. Something like
```nix
albatross = stdenv.mkDerivation rec {     
  pname = "albatross";     
  inherit (src) version;     
     
  src = lib.head (builtins.filter (p: p.tlType == "run") texlive.albatross.pkgs);     
     
  dontBuild = true;     
  doCheck = false;     
     
  passAsFile = [ "wrapperScript" ];     
  wrapperScript = ''     
   #!${runtimeShell}     
   exec ${jdk}/bin/java -jar $out/bin/.albatross-unwrapped.jar $@     
  '';     
     
  installPhase = ''     
    runHook preInstall     
     
    mkdir -p $out/bin     
    cp scripts/albatross/albatross.jar $out/bin/.albatross-unwrapped.jar     
    sed "s|\$out|$out|" $wrapperScriptPath > $out/bin/albatross     
    chmod +x $out/bin/albatross     
     
    runHook postInstall     
  '';     
     
  meta = with lib; {     
    description = "command line tool for finding fonts that contain a given (Unicode) glyph.";     
    homepage    = "https://ctan.org/pkg/albatross";     
    license     = licenses.bsd3;     
    sourceProvenance = with sourceTypes; [ binaryBytecode ];     
    maintainers = with maintainers; [ ];     
    platforms   = platforms.all;     
  };     
};  
```
works, but since the source is also distributed via tlnet (`  src = lib.head (builtins.filter (p: p.tlType == "source") texlive.albatross.pkgs); `), we also could (should?) build it from source.
