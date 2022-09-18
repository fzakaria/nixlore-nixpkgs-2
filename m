From: "barendventer" <barendventer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server for GHC 9.0.x compiled without hls-tactics-plugin
Date: Sun, 18 Sep 2022 05:28:15 +0000
Message-ID: <177759.c1250195283@nixpkgs.nixlore.dev>
In-Reply-To: <177759@nixpkgs.nixlore.dev>
References: <177759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177759#issuecomment-1250195283
X-GitHub-Login: barendventer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Wingman is not supported on GHC later than version 8.10. Pointing VSCode at `haskell-language-server-wrapper` as its executable and using it in a project configured to use GHC 8.10.7, I get this output from the nix-shell:

```
[nix-shell:~/source/repos/jazzlump]$ haskell-language-server-wrapper --list-plugins
No 'hie.yaml' found. Try to discover the project type!
Run entered for haskell-language-server-wrapper(haskell-language-server-wrapper) Version 1.7.0.0 x86_64 ghc-9.0.2
Current directory: /home/kaidelong/source/repos/jazzlump
Operating system: linux
Arguments: ["--list-plugins"]
Cradle directory: /home/kaidelong/source/repos/jazzlump
Cradle type: Cabal

Tool versions found on the $PATH
cabal:          3.6.2.0
stack:          Not found
ghc:            8.10.7


Consulting the cradle to get project GHC version...
Project GHC version: 8.10.7
haskell-language-server exe candidates: ["haskell-language-server-8.10.7","haskell-language-server"]
Launching haskell-language-server exe at:/nix/store/r08msgdb3rka4xpdh6klvc9kmx5fwb69-haskell-language-server-1.7.0.0/bin/haskell-language-server-8.10.7
2022-09-18T05:25:07.627159Z | Info | No log file specified; using stderr.
LSPRecorderCallback
alternateNumberFormat
callHierarchy
changeTypeSignature
. #etc etc
.
.
tactics
```

So I think the package is actually behaving correctly. Hopefully the problem will resolve itself once wingman is supported in later GHC versions?

PS: Looks like it actually works, too:
![image](https://user-images.githubusercontent.com/1979742/190887192-019c1709-3dea-4785-88ec-3d12017dabcc.png)
