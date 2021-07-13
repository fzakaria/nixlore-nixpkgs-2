From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flask-appbuilder crashes on initialisation
Date: Tue, 13 Jul 2021 09:53:31 +0000
Message-ID: <129557.c878946854@nixpkgs.nixlore.dev>
In-Reply-To: <129557@nixpkgs.nixlore.dev>
References: <129557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129557#issuecomment-878946854
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else stumbles upon this issue, my workaround is to use the version from 20.09 in a nix-shell:
```
# add old nixos channel: sudo nix-channel --add https://nixos.org/channels/nixos-20.09 nixos-old
#sudo nix-channel --update
with (import <nixos-old> {});
let
  my-python-packages = python-packages: with python-packages; [
    pandas
    flask-appbuilder
    email_validator
    xlrd
  ];
  python-with-my-packages = python3.withPackages my-python-packages;
in
mkShell {
  buildInputs = [
    python-with-my-packages
  ];
}
```
