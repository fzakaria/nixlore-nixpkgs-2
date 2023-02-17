From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Fri, 17 Feb 2023 18:04:01 +0000
Message-ID: <216285.c1435047168@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1435047168
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to try my Proof of Concept? Create `shell.nix`:
```nix
with import <nixpkgs> {};
pkgs.mkShell rec {
  packages = [
    dotnet-sdk_7
    (
      let 
        dt = (callPackage (fetchurl { url = "https://raw.githubusercontent.com/WhiteBlackGoose/dotfiles/5e703f790949ce3d9024a9c6ae9c98367aa75a9a/envs/dotnet-tool.nix"; sha256 = "sha256-zWvADeThJtZo4h5JiuJuhQnpbq4jcdi/1WKOVYgGUkc="; }) {});
      in
        dt.combineTools dotnet-sdk_7 
          (with dt.tools; [
            dotnet-repl
          ])
    )
  ];
}
```
Please let me know what you think about this.

List of tools I declared so far are in the [source file](https://raw.githubusercontent.com/WhiteBlackGoose/dotfiles/5e703f790949ce3d9024a9c6ae9c98367aa75a9a/envs/dotnet-tool.nix) of the tool fetcher.
