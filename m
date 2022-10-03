From: "DawidJanczak" <DawidJanczak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Mon, 03 Oct 2022 06:52:35 +0000
Message-ID: <99280.c1265008577@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1265008577
X-GitHub-Login: DawidJanczak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Apologies if this is something obvious since I'm pretty new to nix, but the following doesn't work for me:
```
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/a62844b30250.tar.gz") {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.google-cloud-sdk.withExtraComponents [pkgs.google-cloud-sdk.components.cloud-build-local]
...
```
fails with `error: Dependency is not of a valid type: element 1 of buildInputs for nix-shell`

I'm pretty sure I'm doing something wrong, but can't figure it out, would appreciate some help.
