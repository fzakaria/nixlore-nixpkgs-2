From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: add shell completions
Date: Sun, 13 Aug 2023 15:34:34 +0000
Message-ID: <248916.rc1292812877@nixpkgs.nixlore.dev>
In-Reply-To: <248916.patch.f0a3451322f1@nixpkgs.nixlore.dev>
References: <248916@nixpkgs.nixlore.dev> <248916.patch.f0a3451322f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248916#discussion_r1292812877
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -22,6 +25,14 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ ruamel-yaml xmltodict pygments ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''

What's the emulator doing here?
