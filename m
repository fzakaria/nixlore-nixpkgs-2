From: "guissalustiano" <guissalustiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unfree packages with `nix shell`
Date: Tue, 03 Oct 2023 22:08:25 +0000
Message-ID: <166220.c1745803058@nixpkgs.nixlore.dev>
In-Reply-To: <166220@nixpkgs.nixlore.dev>
References: <166220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166220#issuecomment-1745803058
X-GitHub-Login: guissalustiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also could add in nxpkg import
```
{ pkgs ? (import <nixpkgs> { 
    config.allowUnfree = true;
    config.segger-jlink.acceptLicense = true; 
}), ... }:
pkgs.mkShell {
  packages = with pkgs; [
    nrfconnect
  ];
}
```
