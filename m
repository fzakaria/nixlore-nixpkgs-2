From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qemu-system-x86_64` on `aarch64-darwin` using Rosetta 2?
Date: Thu, 09 Dec 2021 10:21:35 +0000
Message-ID: <148768.c989715126@nixpkgs.nixlore.dev>
In-Reply-To: <148768@nixpkgs.nixlore.dev>
References: <148768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148768#issuecomment-989715126
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(fwiw, if you want to try qemu through rosetta2, or any other package, passing this to nix-shell should do)
```nix
{pkgs ? import <nixpkgs> {system = "x86_64-darwin";}}:

pkgs.mkShell {
  packages = [ pkgs.qemu ];
}
```
