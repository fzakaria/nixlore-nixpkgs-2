From: "learnitall" <learnitall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Tue, 04 Oct 2022 22:01:49 +0000
Message-ID: <99280.c1267627236@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1267627236
X-GitHub-Login: learnitall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was facing the same deal, but came across this: https://github.com/michielboekhoff/nixos-conf/commit/3833fcc9a67f071e4191dfb751ea4bb8a2b76a69. Try adding `()` around the package in your `buildInputs`, should fix the issue:
```
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/a62844b30250.tar.gz") {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.google-cloud-sdk.withExtraComponents [pkgs.google-cloud-sdk.components.cloud-build-local])
  ];
}
```
