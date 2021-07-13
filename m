From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Tue, 13 Jul 2021 17:42:52 +0000
Message-ID: <130063.rc668981324@nixpkgs.nixlore.dev>
In-Reply-To: <130063.patch.79c92e4f060d@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.patch.79c92e4f060d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r668981324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,22 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      buildInputs = [
> +        pkgs.makeWrapper
> +        pkgs.nodePackages.node-gyp-build
> +        pkgs.libtool
> +        pkgs.autoconf
> +        pkgs.automake

unsure about how node packages work, but this would be proper for mkDerivation
```suggestion
      nativeBuildInputs = [
          pkgs.makeWrapper
          pkgs.libtool
          pkgs.autoconf
          pkgs.automake
      ];
      
      buildInputs = [
        pkgs.nodePackages.node-gyp-build   
```
