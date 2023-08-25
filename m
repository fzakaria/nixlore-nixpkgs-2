From: "mateusvmv" <mateusvmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Fri, 25 Aug 2023 16:45:51 +0000
Message-ID: <238025.c1693651188@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1693651188
X-GitHub-Login: mateusvmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround, setting the TZ environment variable:
```nix
{ pkgs, ... }:
let
        patched-firefox = pkgs.symlinkJoin {
                name= "patched-firefox";
                paths = [ pkgs.firefox ];
                buildInputs = [ pkgs.makeWrapper ];
                postBuild = ''
                        wrapProgram "$out/bin/firefox" --set TZ /etc/localtime
                '';
        };
in
{
        home.packages = with pkgs; [
                patched-firefox
        ];
}
```
