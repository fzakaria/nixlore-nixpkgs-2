From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Mon, 14 Nov 2022 19:28:37 +0000
Message-ID: <201227.c1314267322@nixpkgs.nixlore.dev>
In-Reply-To: <201227@nixpkgs.nixlore.dev>
References: <201227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201227#issuecomment-1314267322
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently builds are failing, but I don't know why yet...

```
these 2 derivations will be built:
  /nix/store/09xchvf5djf9p6zpalg733jxhgyxrbf5-git-team-1.8.0-go-modules.drv
  /nix/store/5nv76wrl5li2ck3lad4gq2k5z4razanf-git-team-1.8.0.drv
building '/nix/store/09xchvf5djf9p6zpalg733jxhgyxrbf5-git-team-1.8.0-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/nf33wnzcpf3jll4jpd3xyghi4dhd1isa-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
go: downloading github.com/urfave/cli/v2 v2.19.2
go: downloading github.com/fatih/color v1.13.0
go: downloading github.com/stretchr/testify v1.7.0
github.com/hekmekk/git-team imports
        github.com/urfave/cli/v2: github.com/urfave/cli/v2@v2.19.2: Get "https://proxy.golang.org/github.com/urfave/cli/v2/@v/v2.19.2.zip": x509: OSStatus -26276
github.com/hekmekk/git-team/src/command/assignments/add/cliadapter/event imports
        github.com/fatih/color: github.com/fatih/color@v1.13.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.13.0.zip": x509: OSStatus -26276
github.com/hekmekk/git-team/src/shared/activation/scope tested by
        github.com/hekmekk/git-team/src/shared/activation/scope.test imports
        github.com/stretchr/testify/require: github.com/stretchr/testify@v1.7.0: Get "https://proxy.golang.org/github.com/stretchr/testify/@v/v1.7.0.zip": x509: OSStatus -26276
github.com/hekmekk/git-team/src/shared/completion tested by
        github.com/hekmekk/git-team/src/shared/completion.test imports
        github.com/hekmekk/git-team/mocks/shared/gitconfig/interface: github.com/cpuguy83/go-md2man/v2@v2.0.2: Get "https://proxy.golang.org/github.com/cpuguy83/go-md2man/v2/@v/v2.0.2.mod": x509: OSStatus -26276
github.com/hekmekk/git-team/src/shared/completion tested by
        github.com/hekmekk/git-team/src/shared/completion.test imports
        github.com/stretchr/testify/mock: github.com/stretchr/testify@v1.7.0: Get "https://proxy.golang.org/github.com/stretchr/testify/@v/v1.7.0.zip": x509: OSStatus -26276
error: builder for '/nix/store/09xchvf5djf9p6zpalg733jxhgyxrbf5-git-team-1.8.0-go-modules.drv' failed with exit code 1;
       last 23 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/nf33wnzcpf3jll4jpd3xyghi4dhd1isa-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > go: downloading github.com/urfave/cli/v2 v2.19.2
       > go: downloading github.com/fatih/color v1.13.0
       > go: downloading github.com/stretchr/testify v1.7.0
       > github.com/hekmekk/git-team imports
       >     github.com/urfave/cli/v2: github.com/urfave/cli/v2@v2.19.2: Get "https://proxy.golang.org/github.com/urfave/cli/v2/@v/v2.19.2.zip": x509: OSStatus -26276
       > github.com/hekmekk/git-team/src/command/assignments/add/cliadapter/event imports
       >    github.com/fatih/color: github.com/fatih/color@v1.13.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.13.0.zip": x509: OSStatus -26276
       > github.com/hekmekk/git-team/src/shared/activation/scope tested by
       >         github.com/hekmekk/git-team/src/shared/activation/scope.test imports
       >   github.com/stretchr/testify/require: github.com/stretchr/testify@v1.7.0: Get "https://proxy.golang.org/github.com/stretchr/testify/@v/v1.7.0.zip": x509: OSStatus -26276
       > github.com/hekmekk/git-team/src/shared/completion tested by
       >  github.com/hekmekk/git-team/src/shared/completion.test imports
       >         github.com/hekmekk/git-team/mocks/shared/gitconfig/interface: github.com/cpuguy83/go-md2man/v2@v2.0.2: Get "https://proxy.golang.org/github.com/cpuguy83/go-md2man/v2/@v/v2.0.2.mod": x509: OSStatus -26276
       > github.com/hekmekk/git-team/src/shared/completion tested by
       >       github.com/hekmekk/git-team/src/shared/completion.test imports
       >         github.com/stretchr/testify/mock: github.com/stretchr/testify@v1.7.0: Get "https://proxy.golang.org/github.com/stretchr/testify/@v/v1.7.0.zip": x509: OSStatus -26276
       For full logs, run 'nix log /nix/store/09xchvf5djf9p6zpalg733jxhgyxrbf5-git-team-1.8.0-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/5nv76wrl5li2ck3lad4gq2k5z4razanf-git-team-1.8.0.drv' failed to build
```
