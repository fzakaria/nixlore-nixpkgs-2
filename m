From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Tue, 19 Apr 2022 09:06:59 +0000
Message-ID: <163374.c1102349348@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1102349348
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbg what version of nix are you running? I had the same issue and was able to fix it by running a stable version of nix-env once:

# Problem example

```
$ nix-env -iA nixpkgs.nixpkgs-fmt
replacing old 'nixpkgs-fmt-1.2.0'
installing 'nixpkgs-fmt-1.2.0'
error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at /nix/store/7sh64rs37jggd00zlxxx1afav1yn6f60-env-manifest.nix:1:4991:
```

# Solution

Install stable version of nix:

```
$ nix-channel --add https://nixos.org/channels/nixpkgs-21.11-darwin stable
$ nix-channel --update
unpacking channels...
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
stable https://nixos.org/channels/nixpkgs-21.11-darwin
$ env NIX_PATH="REPEAT=/dev/null" nix-env -iA stable.nix   
installing 'nix-2.3.16'
# output omitted ...
building '/nix/store/75vfjxsy1clpm53y7v68pgf0b81lsypv-user-environment.drv'...
$ nix-env --version
nix-env (Nix) 2.7.0
$ ~/.nix-profile/bin/nix-env --version
nix-env (Nix) 2.3.16
```

Install a single derivation with the stable version of nixpkgs. After that, the old version works as well.


```
$ ~/.nix-profile/bin/nix-env -iA nixpkgs.nixpkgs-fmt
replacing old 'nixpkgs-fmt-1.2.0'
installing 'nixpkgs-fmt-1.2.0'
$ nix-env -iA nixpkgs.nixpkgs-fmt
replacing old 'nixpkgs-fmt-1.2.0'
installing 'nixpkgs-fmt-1.2.0'
```

Afterwards, you can even `nix-env -e nix` to remove the stable version and it still works. I'm not sure why.
