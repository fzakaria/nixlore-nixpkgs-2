From: "JesusSierralaya" <JesusSierralaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PyGLM
Date: Fri, 23 Jun 2023 00:05:58 +0000
Message-ID: <235502.c1603457864@nixpkgs.nixlore.dev>
In-Reply-To: <235502@nixpkgs.nixlore.dev>
References: <235502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235502#issuecomment-1603457864
X-GitHub-Login: JesusSierralaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using version 2.5.7 without issues, but can't run the latest 2.7.0. Here's my code, which might be helpful from my configuration.nix
```
 environment.systemPackages = with pkgs; [
	wget
        # more system packages
  (python3.withPackages(ps: with ps; [
    numpy
    # more python packages
    # PyGLM the most recent version has errors
    (
    buildPythonPackage rec {
      pname = "PyGLM";
      version = "2.5.7";
      src = fetchPypi {
        inherit pname version;
        sha256 = "38fdff84e6416decffe1c5874632807d58b98c5508cca3579bb2f5332e099fd8";
      };
      doCheck = false;
      #propagaBuildInputs = [
      #];
      }
    )
    # More packages
  ]))
  ];
```
