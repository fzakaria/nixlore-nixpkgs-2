From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Fri, 17 Feb 2023 18:42:46 +0000
Message-ID: <216285.c1435087771@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1435087771
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And even shorter repo if `dotnet-tool.nix` is located in the same place as for me `/etc/nixos/envs`:
```nix
nix-shell -p "let dt = callPackage "/etc/nixos/envs/dotnet-tool.nix" {}; in dt.combineTools pkgs.dotnet-sdk_7 [ dt.tools.dotnet-repl ]"
```

That doesn't even put dotnet package in $PATH, so it could be used for normal packages, basically, without dotnet in sight.
