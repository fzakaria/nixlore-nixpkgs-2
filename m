From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luna-icons: 1.2 -> 1.3
Date: Thu, 12 Aug 2021 16:00:38 +0000
Message-ID: <133623.c897759882@nixpkgs.nixlore.dev>
In-Reply-To: <133623@nixpkgs.nixlore.dev>
References: <133623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133623#issuecomment-897759882
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello
> > ```
> > * `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 133623"` works without issue for me
> > 
> > * after pulling your branch and `sudo nixos-rebuild switch  -I nixpkgs=/tmp/nixpkgs -I nixos-config=./NixOS/Systems/$HOSTNAME/configuration.nix`
> >   i tested your package and it seems to be working as expected
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > ![image](https://user-images.githubusercontent.com/8208767/129219596-8e58438a-410e-4bd1-9d7f-f72b5282966f.png)
> 
> that script looks nice, could you post it?

* Hello i installed nvd package: 
https://gitlab.com/khumba/nvd

* the script for nixos derivation is 
`ls "/nix/var/nix/profiles" | tail -n 2 | awk '{print "/nix/var/nix/profiles/" $0}' - | xargs nvd diff`

* the script for home-manager derivation is 
`ls -d /nix/var/nix/profiles/per-user/$USER/home* | tail -n 2 | xargs nvd diff`

if you want my "pr-testing" script this is it:
```bash
#!/usr/bin/env sh

set -o errexit
set -o nounset
set -o pipefail

# make sure you have a working pkgs.gh with configured credentials

# github nixos organisation location
GITHUB_NIXOS_DIR="/home/$USER/Documents/github.com/NixOS"
# make sure you have nixos/nixpkgs repo somewhere
GITHUB_NIXPKGS_REPO="/home/$USER/Documents/github.com/NixOS/nixpkgs"
# custom nixos configuration location
NIXOS_CONFIG="/home/$USER/Documents/gitlab.com/$USER/dotnix"

if [ $# -eq 0 ]; then
    echo "No arguments supplied"
    exit 1
fi

if [[ -d "$GITHUB_NIXPKGS_REPO" ]]; then
    cd $GITHUB_NIXPKGS_REPO
    git checkout master
    git pull
    gh pr checkout $1
else
    mkdir -p $GITHUB_NIXOS_DIR
    cd $GITHUB_NIXOS_DIR
    git clone git@github.com:NixOS/nixpkgs.git
    cd $GITHUB_NIXPKGS_REPO
    gh pr checkout $1
fi

### REVIEW PHASE
# for now we need to exit nix-shell otherwize it wont work
#nixpkgs-review pr $1

cd $NIXOS_CONFIG
if [[ -f "./NixOS/Systems/$HOSTNAME/configuration.nix" ]]; then
    echo "##"
    echo "## sudo nixos-rebuild switch --cores 2 --upgrade -I nixpkgs=$GITHUB_NIXPKGS_REPO -I nixos-config=./NixOS/Systems/$HOSTNAME/configuration.nix"
    echo "##"
    sudo nixos-rebuild switch --cores 2 --upgrade \
    -I nixpkgs=$GITHUB_NIXPKGS_REPO \
    -I nixos-config=./NixOS/Systems/$HOSTNAME/configuration.nix
    echo ""

    echo "#### DIFF ####"
    echo ""
    ls "/nix/var/nix/profiles" | tail -n 2 | awk '{print "/nix/var/nix/profiles/" $0}' - | xargs nvd diff
    echo ""
else
    echo "file: $NIXOS_CONFIG/NixOS/Systems/$HOSTNAME/configuration.nix not found"
fi
```
