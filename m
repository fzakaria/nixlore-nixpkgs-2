From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-{13,14}: mark insecure
Date: Fri, 19 Mar 2021 15:43:06 +0000
Message-ID: <116935.c802925812@nixpkgs.nixlore.dev>
In-Reply-To: <116935@nixpkgs.nixlore.dev>
References: <116935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116935#issuecomment-802925812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that the adoptopenjdk attributes are functions instead of packages. Is this for a reason? It seems nicer for users to be able to just use these as packages without having to call them first.

```
nix-repl> adoptopenjdk-bin-15-packages-linux.jdk-hotspot                     
«lambda @ /home/user/h/nixpkgs/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix:3:1»

nix-repl> callPackage adoptopenjdk-bin-15-packages-linux.jdk-hotspot {}
«derivation /nix/store/d8h2zq4lpclcn6c2mqjxq78bqi6hcg83-adoptopenjdk-hotspot-bin-15.0.1.drv»

```
