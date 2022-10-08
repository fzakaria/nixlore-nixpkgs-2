From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmopolitan/cosmocc
Date: Sat, 08 Oct 2022 20:45:49 +0000
Message-ID: <195127.c1272394788@nixpkgs.nixlore.dev>
In-Reply-To: <195127@nixpkgs.nixlore.dev>
References: <195127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195127#issuecomment-1272394788
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current progress (ish)
```nix
{ stdenv, lib, cosmopolitan }:

stdenv.mkDerivation {
  pname = "cosmocc";                                                                                                                                          
  inherit (cosmopolitan) src version;                                                                                                                         
                                                                                                                                                              
  doInstallCheck = true;                                                                                                                                      
  dontBuild = true;                                                                                                                                           
                                                                                                                                                              
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    install tool/scripts/cosmocc $out/bin
    sed 's|/opt/cosmos|${cosmopolitan.dist}|g' -i $out/bin/cosmocc
    sed 's|/opt/cosmo|${cosmopolitan.dist}|g' -i $out/bin/cosmocc
    runHook postInstall
  '';

  installCheckPhase = ''
    printf 'int main() { return 0; }\n' >hello.c
    $out/bin/cosmocc hello.c                                                                                                                                  
    ./a.out                                                                                                                                                   
  '';                                                                                                                                                         
                                                                                                                                                              
  meta = with lib; {                                                                                                                                          
    homepage = "https://justine.lol/cosmopolitan/";                                                                                                           
    description = "compiler for Cosmopolitan C programs";                                                                                                     
    license = licenses.mit;                                                                                                                                   
    maintainers = teams.cosmopolitan.members;                                                                                                                 
  };                                                                                                                                                          
}
