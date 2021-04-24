From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Sat, 24 Apr 2021 17:50:21 +0000
Message-ID: <119967.rc619688473@nixpkgs.nixlore.dev>
In-Reply-To: <119967.r644053367@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev> <119967.r644053367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#discussion_r619688473
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -3,14 +3,14 @@
>  {
>    description = "A collection of packages for the Nix package manager";
>  
> -  outputs = { self }:
> +  inputs.lib = "path:./lib";

```suggestion
```
I might be wrong about this, but I believe this has a serious concern that the nixpkgs `flake.lock` has to be updated whenever lib is updated. And if its not, then the `nixpkgs` flake will break for everyone. I don't think thats a fair ask for lib contributors who might not be familiar with flakes or not even have it installed. 

Until theres proper tooling - checks, auto update lockfile - I don't think nixpkgs should do any sub flaking. I would say leave nixpkgs's flake.nix as it is with the `import ./lib` and just add a flake.nix for lib.
