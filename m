From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: add shell completions
Date: Sun, 13 Aug 2023 16:24:36 +0000
Message-ID: <248916.rc1292820783@nixpkgs.nixlore.dev>
In-Reply-To: <248916.rc1292812877@nixpkgs.nixlore.dev>
References: <248916@nixpkgs.nixlore.dev> <248916.rc1292812877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248916#discussion_r1292820783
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

That's an ..interesting pattern which kinda goes against the purpose of cross. I don't see a quick other way around that problem other than to disable completions on cross so I guess this is how it is.
