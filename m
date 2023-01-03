From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 22:51:33 +0000
Message-ID: <208380.rc1061016608@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187264@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061016608
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +stdenv.mkDerivation ({
> +  pname = lib.concatMapStringsSep "-" (package: package.name) sortedPackages;
> +  version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
> +  src = map (package:
> +    if os != null && builtins.hasAttr os package.archives then package.archives.${os} else package.archives.all
> +  ) packages;
> +  buildInputs = [ unzip ] ++ buildInputs;

it's not due to splicing, nativeBuildInputs is being overriden by the `// extraParams`
https://github.com/NixOS/nixpkgs/blob/39bc9634f64232e817ddc910f5b683c146f2b454/pkgs/development/mobile/androidenv/platform-tools.nix#L5
