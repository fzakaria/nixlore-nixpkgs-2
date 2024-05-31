From: "miklevin" <miklevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: JupyterLab Desktop
Date: Fri, 31 May 2024 01:06:59 +0000
Message-ID: <201567.c2141068488@nixpkgs.nixlore.dev>
In-Reply-To: <201567@nixpkgs.nixlore.dev>
References: <201567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201567#issuecomment-2141068488
X-GitHub-Login: miklevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried and failed...
```nix
with import <nixpkgs> {};    
    
stdenv.mkDerivation rec {    
  pname = "jupyterlab-electron";    
  version = "4.2.1";    
    
  src = fetchurl {    
    url = "https://github.com/jupyterlab/jupyterlab-desktop/releases/download/v4.2.1-1/JupyterLab-Setup-Debian-x64.deb";    
    sha256 = "1jc8a0ga620zp7njsd4v59yvgw9nm2bb2cyyibfsph75lzw9lz8d"; # Replace with actual SHA256 hash    
  };    
    
  nativeBuildInputs = [ dpkg ];    
    
  unpackPhase = ''    
    dpkg-deb -x $src $out    
  '';    
    
  installPhase = ''    
    mkdir -p $out/bin    
    ln -s $out/usr/share/jupyterlab-desktop/JupyterLab $out/bin/jupyterlab    
  '';    
    
  meta = with import <nixpkgs/lib>; {    
    description = "JupyterLab Desktop (Electron)";    
    homepage = "https://github.com/jupyterlab/jupyterlab-desktop";    
    license = licenses.bsd3;    
    maintainers = [ maintainers.yourself ];    
  };    
}
```
