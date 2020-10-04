From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs spyder - ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
Date: Sun, 04 Oct 2020 12:33:54 +0000
Message-ID: <99455.c703249088@nixpkgs.nixlore.dev>
In-Reply-To: <99455@nixpkgs.nixlore.dev>
References: <99455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99455#issuecomment-703249088
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/share_VM]$ python 
bash: /nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/python: Argument list too long
bash: /nix/store/kn11223r7pi8fh9pvwj2y7kbc2wncc3h-direnv-2.21.2-bin/bin/direnv: Argument list too long
```

---- 

it comes when I mix pkgs channels 

```
nixPkgs_spyder = import (builtins.fetchGit {
      name = "nixpkgs-unstable_spyder";

      url = "https://github.com/nixos/nixpkgs-channels.git";
      ref = "refs/heads/nixpkgs-unstable";
      rev = "502845c3e31ef3de0e424f3fcb09217df2ce6df6"; #  "date": "2020-09-26T09:12:52+02:00",
  }) { config= { allowUnfree = true;  };  };

nixPkgs_spyder-spyder
```

and it crashes

--- 
all other pkgs are from 

```
mach-nix = import (builtins.fetchGit {
    url = "https://github.com/DavHau/mach-nix/";
    ref = "refs/tags/2.4.1";
  });
  nixPkgs = import mach-nix.nixpkgs.path {config= { allowUnfree = true; permittedInsecurePackages = [ "openssl-1.0.2u" ]; }; };
```
